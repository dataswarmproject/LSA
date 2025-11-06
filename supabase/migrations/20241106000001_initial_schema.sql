-- ============================================================================
-- LSA INTERPRETER - INITIAL DATABASE SCHEMA
-- ============================================================================
-- Description: Complete database schema for Algeria's Sign Language Interpreter
-- Version: 1.0.0
-- Date: 2024-11-06
-- ============================================================================

-- Enable necessary extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ============================================================================
-- ENUMS
-- ============================================================================

CREATE TYPE user_type AS ENUM (
  'deaf_user',
  'learner',
  'interpreter',
  'educator',
  'institution',
  'admin'
);

CREATE TYPE subscription_tier AS ENUM (
  'free',
  'premium',
  'professional',
  'institutional'
);

CREATE TYPE sign_difficulty AS ENUM (
  'beginner',
  'intermediate',
  'advanced'
);

CREATE TYPE sign_category AS ENUM (
  'alphabet',
  'numbers',
  'greetings',
  'family',
  'colors',
  'food',
  'time',
  'places',
  'actions',
  'emotions',
  'questions',
  'medical',
  'education',
  'technology',
  'religion',
  'common_phrases',
  'other'
);

CREATE TYPE learning_status AS ENUM (
  'not_started',
  'in_progress',
  'completed'
);

CREATE TYPE contribution_status AS ENUM (
  'pending',
  'approved',
  'rejected'
);

CREATE TYPE translation_type AS ENUM (
  'sign_to_text',
  'text_to_sign'
);

-- ============================================================================
-- PROFILES TABLE
-- ============================================================================
-- Extends Supabase auth.users with additional user information

CREATE TABLE profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  user_type user_type NOT NULL DEFAULT 'learner',
  full_name TEXT NOT NULL,
  avatar_url TEXT,
  bio TEXT,
  preferred_language TEXT DEFAULT 'ar' CHECK (preferred_language IN ('ar', 'fr', 'en')),
  region TEXT, -- Algerian wilaya
  date_of_birth DATE,
  phone_number TEXT,
  institution_name TEXT, -- For institutional users
  subscription_tier subscription_tier DEFAULT 'free',
  points INTEGER DEFAULT 0,
  level INTEGER DEFAULT 1,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================================================
-- USER PREFERENCES
-- ============================================================================

CREATE TABLE user_preferences (
  user_id UUID PRIMARY KEY REFERENCES profiles(id) ON DELETE CASCADE,
  theme TEXT DEFAULT 'system' CHECK (theme IN ('light', 'dark', 'system')),
  font_size TEXT DEFAULT 'medium' CHECK (font_size IN ('small', 'medium', 'large', 'xl')),
  high_contrast_mode BOOLEAN DEFAULT FALSE,
  reduce_motion BOOLEAN DEFAULT FALSE,
  enable_haptic_feedback BOOLEAN DEFAULT TRUE,
  enable_sound_effects BOOLEAN DEFAULT TRUE,
  enable_notifications BOOLEAN DEFAULT TRUE,
  camera_mirror BOOLEAN DEFAULT TRUE,
  avatar_style TEXT DEFAULT 'realistic',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================================================
-- SIGNS TABLE
-- ============================================================================
-- Core dictionary of LSA signs

CREATE TABLE signs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name_ar TEXT NOT NULL,
  name_fr TEXT,
  name_en TEXT,
  description_ar TEXT,
  description_fr TEXT,
  description_en TEXT,
  category sign_category NOT NULL,
  difficulty sign_difficulty DEFAULT 'beginner',

  -- Media
  video_url TEXT NOT NULL,
  thumbnail_url TEXT,
  gif_url TEXT,

  -- ML Data
  landmark_pattern JSONB, -- Reference MediaPipe landmarks pattern
  animation_data JSONB, -- 3D avatar animation keyframes

  -- Metadata
  usage_count INTEGER DEFAULT 0,
  is_verified BOOLEAN DEFAULT FALSE,
  regional_variant TEXT[], -- Array of region codes where sign varies
  alternative_signs UUID[], -- Alternative ways to express same meaning
  related_signs UUID[], -- Similar or related signs

  -- Attribution
  created_by UUID REFERENCES profiles(id),
  verified_by UUID REFERENCES profiles(id),

  -- Timestamps
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Indexes for performance
CREATE INDEX idx_signs_category ON signs(category);
CREATE INDEX idx_signs_difficulty ON signs(difficulty);
CREATE INDEX idx_signs_name_ar ON signs USING gin(to_tsvector('arabic', name_ar));
CREATE INDEX idx_signs_name_fr ON signs USING gin(to_tsvector('french', name_fr));
CREATE INDEX idx_signs_name_en ON signs USING gin(to_tsvector('english', name_en));
CREATE INDEX idx_signs_verified ON signs(is_verified) WHERE is_verified = TRUE;

-- ============================================================================
-- TRANSLATIONS TABLE
-- ============================================================================
-- History of all translations performed

CREATE TABLE translations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE SET NULL,

  -- Translation details
  type translation_type NOT NULL,
  input_text TEXT,
  output_text TEXT,
  detected_signs UUID[], -- Array of sign IDs detected
  confidence_scores JSONB, -- Confidence scores for each detection

  -- Context
  session_id TEXT, -- Groups translations in same conversation
  duration_ms INTEGER, -- How long translation took

  -- Metadata
  ip_address INET,
  user_agent TEXT,
  device_type TEXT,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_translations_user_id ON translations(user_id);
CREATE INDEX idx_translations_created_at ON translations(created_at DESC);
CREATE INDEX idx_translations_session_id ON translations(session_id);

-- ============================================================================
-- LEARNING MODULES
-- ============================================================================

CREATE TABLE learning_modules (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title_ar TEXT NOT NULL,
  title_fr TEXT,
  title_en TEXT,
  description_ar TEXT,
  description_fr TEXT,
  description_en TEXT,
  level sign_difficulty NOT NULL,
  category sign_category,
  order_index INTEGER NOT NULL,
  total_lessons INTEGER DEFAULT 0,
  duration_minutes INTEGER,
  thumbnail_url TEXT,
  is_published BOOLEAN DEFAULT FALSE,
  prerequisites UUID[], -- Array of module IDs that must be completed first
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_learning_modules_level ON learning_modules(level);
CREATE INDEX idx_learning_modules_published ON learning_modules(is_published) WHERE is_published = TRUE;

-- ============================================================================
-- LESSONS
-- ============================================================================

CREATE TABLE lessons (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  module_id UUID REFERENCES learning_modules(id) ON DELETE CASCADE,
  title_ar TEXT NOT NULL,
  title_fr TEXT,
  title_en TEXT,
  content_ar JSONB, -- Rich content: text, images, videos
  content_fr JSONB,
  content_en JSONB,
  signs UUID[], -- Array of sign IDs taught in this lesson
  order_index INTEGER NOT NULL,
  duration_minutes INTEGER,
  has_quiz BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_lessons_module_id ON lessons(module_id);
CREATE INDEX idx_lessons_order ON lessons(module_id, order_index);

-- ============================================================================
-- QUIZ QUESTIONS
-- ============================================================================

CREATE TABLE quiz_questions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  lesson_id UUID REFERENCES lessons(id) ON DELETE CASCADE,
  question_text_ar TEXT NOT NULL,
  question_text_fr TEXT,
  question_text_en TEXT,
  question_type TEXT CHECK (question_type IN ('multiple_choice', 'sign_recognition', 'sign_production', 'matching')),
  options JSONB, -- Array of answer options
  correct_answer TEXT NOT NULL,
  explanation_ar TEXT,
  explanation_fr TEXT,
  explanation_en TEXT,
  points INTEGER DEFAULT 10,
  order_index INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================================================
-- USER PROGRESS
-- ============================================================================

CREATE TABLE user_progress (
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  lesson_id UUID REFERENCES lessons(id) ON DELETE CASCADE,
  status learning_status DEFAULT 'not_started',
  score INTEGER,
  attempts INTEGER DEFAULT 0,
  time_spent_minutes INTEGER DEFAULT 0,
  started_at TIMESTAMP WITH TIME ZONE,
  completed_at TIMESTAMP WITH TIME ZONE,
  PRIMARY KEY (user_id, lesson_id)
);

CREATE INDEX idx_user_progress_user_id ON user_progress(user_id);
CREATE INDEX idx_user_progress_status ON user_progress(user_id, status);

-- ============================================================================
-- CERTIFICATES
-- ============================================================================

CREATE TABLE certificates (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  module_id UUID REFERENCES learning_modules(id) ON DELETE SET NULL,
  certificate_number TEXT UNIQUE NOT NULL,
  certificate_url TEXT,
  final_score INTEGER,
  issued_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_certificates_user_id ON certificates(user_id);
CREATE UNIQUE INDEX idx_certificates_number ON certificates(certificate_number);

-- ============================================================================
-- CONTRIBUTIONS
-- ============================================================================
-- User-submitted signs for review

CREATE TABLE contributions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
  type TEXT CHECK (type IN ('new_sign', 'correction', 'regional_variant', 'alternative')),
  status contribution_status DEFAULT 'pending',

  -- Sign data
  sign_data JSONB NOT NULL, -- All sign information
  video_url TEXT,
  thumbnail_url TEXT,

  -- Review
  reviewed_by UUID REFERENCES profiles(id),
  reviewed_at TIMESTAMP WITH TIME ZONE,
  review_comments TEXT,
  approved_sign_id UUID REFERENCES signs(id), -- If approved, link to created sign

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_contributions_user_id ON contributions(user_id);
CREATE INDEX idx_contributions_status ON contributions(status);
CREATE INDEX idx_contributions_pending ON contributions(status) WHERE status = 'pending';

-- ============================================================================
-- FAVORITES
-- ============================================================================

CREATE TABLE favorites (
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  sign_id UUID REFERENCES signs(id) ON DELETE CASCADE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  PRIMARY KEY (user_id, sign_id)
);

CREATE INDEX idx_favorites_user_id ON favorites(user_id);

-- ============================================================================
-- CONVERSATIONS
-- ============================================================================
-- Saved conversation history

CREATE TABLE conversations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  title TEXT,
  messages JSONB NOT NULL, -- Array of message objects
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_conversations_user_id ON conversations(user_id);
CREATE INDEX idx_conversations_updated_at ON conversations(user_id, updated_at DESC);

-- ============================================================================
-- ACHIEVEMENTS
-- ============================================================================

CREATE TABLE achievements (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name_ar TEXT NOT NULL,
  name_fr TEXT,
  name_en TEXT,
  description_ar TEXT,
  description_fr TEXT,
  description_en TEXT,
  icon_url TEXT,
  points INTEGER DEFAULT 0,
  requirement JSONB, -- Criteria for earning achievement
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE user_achievements (
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  achievement_id UUID REFERENCES achievements(id) ON DELETE CASCADE,
  earned_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  PRIMARY KEY (user_id, achievement_id)
);

-- ============================================================================
-- ROW LEVEL SECURITY (RLS)
-- ============================================================================

-- Enable RLS on all tables
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_preferences ENABLE ROW LEVEL SECURITY;
ALTER TABLE signs ENABLE ROW LEVEL SECURITY;
ALTER TABLE translations ENABLE ROW LEVEL SECURITY;
ALTER TABLE learning_modules ENABLE ROW LEVEL SECURITY;
ALTER TABLE lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE quiz_questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE certificates ENABLE ROW LEVEL SECURITY;
ALTER TABLE contributions ENABLE ROW LEVEL SECURITY;
ALTER TABLE favorites ENABLE ROW LEVEL SECURITY;
ALTER TABLE conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE achievements ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_achievements ENABLE ROW LEVEL SECURITY;

-- Profiles policies
CREATE POLICY "Public profiles are viewable by everyone" ON profiles
  FOR SELECT USING (TRUE);

CREATE POLICY "Users can insert their own profile" ON profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update their own profile" ON profiles
  FOR UPDATE USING (auth.uid() = id);

-- User preferences policies
CREATE POLICY "Users can view their own preferences" ON user_preferences
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own preferences" ON user_preferences
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own preferences" ON user_preferences
  FOR UPDATE USING (auth.uid() = user_id);

-- Signs policies (read-only for users, admin can modify)
CREATE POLICY "Signs are viewable by everyone" ON signs
  FOR SELECT USING (TRUE);

-- Translations policies
CREATE POLICY "Users can view their own translations" ON translations
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own translations" ON translations
  FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Learning modules and lessons (public read access)
CREATE POLICY "Learning modules are viewable by everyone" ON learning_modules
  FOR SELECT USING (is_published = TRUE OR EXISTS (
    SELECT 1 FROM profiles WHERE id = auth.uid() AND user_type = 'admin'
  ));

CREATE POLICY "Lessons are viewable by everyone" ON lessons
  FOR SELECT USING (TRUE);

CREATE POLICY "Quiz questions are viewable by everyone" ON quiz_questions
  FOR SELECT USING (TRUE);

-- User progress policies
CREATE POLICY "Users can view their own progress" ON user_progress
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own progress" ON user_progress
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own progress" ON user_progress
  FOR UPDATE USING (auth.uid() = user_id);

-- Certificates policies
CREATE POLICY "Users can view their own certificates" ON certificates
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Certificates are viewable by anyone with the ID" ON certificates
  FOR SELECT USING (TRUE);

-- Contributions policies
CREATE POLICY "Users can view their own contributions" ON contributions
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own contributions" ON contributions
  FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Favorites policies
CREATE POLICY "Users can view their own favorites" ON favorites
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can manage their own favorites" ON favorites
  FOR ALL USING (auth.uid() = user_id);

-- Conversations policies
CREATE POLICY "Users can view their own conversations" ON conversations
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can manage their own conversations" ON conversations
  FOR ALL USING (auth.uid() = user_id);

-- Achievements policies
CREATE POLICY "Achievements are viewable by everyone" ON achievements
  FOR SELECT USING (TRUE);

CREATE POLICY "User achievements are viewable by everyone" ON user_achievements
  FOR SELECT USING (TRUE);

-- ============================================================================
-- FUNCTIONS
-- ============================================================================

-- Function to automatically create profile on user signup
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, full_name, user_type)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'full_name', 'User'),
    COALESCE((NEW.raw_user_meta_data->>'user_type')::user_type, 'learner')
  );

  INSERT INTO public.user_preferences (user_id)
  VALUES (NEW.id);

  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to call the function on new user signup
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply updated_at trigger to tables
CREATE TRIGGER update_profiles_updated_at
  BEFORE UPDATE ON profiles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_user_preferences_updated_at
  BEFORE UPDATE ON user_preferences
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_signs_updated_at
  BEFORE UPDATE ON signs
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_learning_modules_updated_at
  BEFORE UPDATE ON learning_modules
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_lessons_updated_at
  BEFORE UPDATE ON lessons
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_conversations_updated_at
  BEFORE UPDATE ON conversations
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- INITIAL DATA / SEED
-- ============================================================================
-- This will be in a separate seed file

-- ============================================================================
-- END OF MIGRATION
-- ============================================================================
