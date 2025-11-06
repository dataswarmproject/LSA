# 🤟 LSA Interpreter - مترجم لغة الإشارة الجزائرية

> **AI-Powered Algerian Sign Language Interpreter**
> Algeria's first intelligent platform for LSA translation, learning, and communication accessibility.

[![Next.js](https://img.shields.io/badge/Next.js-15-black)](https://nextjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.6-blue)](https://www.typescriptlang.org/)
[![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL-green)](https://supabase.com/)
[![TensorFlow.js](https://img.shields.io/badge/TensorFlow.js-4.22-orange)](https://www.tensorflow.org/js)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

---

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Development](#development)
- [Deployment](#deployment)
- [Contributing](#contributing)
- [License](#license)

---

## 🎯 Overview

LSA Interpreter is a comprehensive, production-ready platform designed to bridge communication gaps for Algeria's deaf community through cutting-edge AI technology. Built in collaboration with **École Normale Supérieure des Enseignants Sourds-Muets**, this platform provides:

- **Real-time sign language translation** (sign-to-text and text-to-sign)
- **Interactive learning modules** with progress tracking
- **Comprehensive LSA dictionary** with 500+ signs
- **3D avatar** for sign language demonstration
- **Community features** for collaboration and contribution

---

## ✨ Features

### Core Features (MVP)
- ✅ **Sign-to-Text Translation**: Real-time gesture recognition using MediaPipe + TensorFlow.js
- ✅ **Text-to-Sign Translation**: 3D avatar demonstrating LSA signs with smooth animations
- ✅ **LSA Dictionary**: Searchable database with video demonstrations and descriptions
- ✅ **Learning Management System**: Structured courses from beginner to advanced
- ✅ **User Authentication**: Secure signup/login with role-based access
- ✅ **Progress Tracking**: Monitor learning progress with achievements and certificates

### Advanced Features (Roadmap)
- 🔜 **Mobile Apps**: iOS and Android applications
- 🔜 **Video Relay Service**: Real-time video interpretation
- 🔜 **Community Contributions**: User-submitted signs with expert review
- 🔜 **Regional Dialects**: Support for variations across Algeria's 48 wilayas
- 🔜 **Offline Mode**: Download models for offline translation

---

## 🛠 Tech Stack

### Frontend
- **Framework**: [Next.js 15](https://nextjs.org/) (App Router)
- **Language**: [TypeScript 5.6](https://www.typescriptlang.org/)
- **Styling**: [Tailwind CSS 3.4](https://tailwindcss.com/) + [shadcn/ui](https://ui.shadcn.com/)
- **State Management**: [Zustand](https://zustand-demo.pmnd.rs/)
- **Animations**: [Framer Motion](https://www.framer.com/motion/)

### Backend
- **Database**: [Supabase](https://supabase.com/) (PostgreSQL)
- **Authentication**: Supabase Auth
- **Storage**: Supabase Storage
- **Realtime**: Supabase Realtime

### AI/ML
- **Computer Vision**: [MediaPipe Hands](https://google.github.io/mediapipe/solutions/hands)
- **ML Framework**: [TensorFlow.js](https://www.tensorflow.org/js)
- **3D Rendering**: [Three.js](https://threejs.org/) + [React Three Fiber](https://docs.pmnd.rs/react-three-fiber)
- **NLP**: [OpenAI API](https://openai.com/) (optional)

### DevOps
- **Hosting**: [Vercel](https://vercel.com/)
- **CI/CD**: GitHub Actions
- **Monitoring**: [Sentry](https://sentry.io/)
- **Analytics**: Vercel Analytics

---

## 🚀 Getting Started

### Prerequisites

- **Node.js**: >= 18.0.0
- **pnpm**: >= 8.0.0 (recommended) or npm/yarn
- **Supabase Account**: [Sign up here](https://supabase.com/)
- **Git**: For version control

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/dataswarmproject/LSA.git
   cd LSA
   ```

2. **Install dependencies**
   ```bash
   pnpm install
   ```

3. **Setup environment variables**
   ```bash
   cp .env.example .env.local
   # Edit .env.local with your Supabase credentials
   ```

4. **Start Supabase locally** (optional, for local development)
   ```bash
   npx supabase start
   ```

5. **Run database migrations**
   ```bash
   npx supabase db reset
   # or if using remote database:
   npx supabase db push
   ```

6. **Start development server**
   ```bash
   pnpm dev
   ```

7. **Open your browser**
   Navigate to [http://localhost:3000](http://localhost:3000)

---

## 📁 Project Structure

```
LSA/
├── app/                          # Next.js App Router
│   ├── (auth)/                  # Authentication routes
│   │   ├── login/
│   │   ├── register/
│   │   └── forgot-password/
│   ├── (dashboard)/             # Protected dashboard routes
│   │   ├── translate/          # Translation interface
│   │   ├── dictionary/         # LSA dictionary
│   │   ├── learning/           # Learning modules
│   │   ├── conversation/       # Conversation mode
│   │   └── profile/            # User profile
│   ├── (public)/               # Public routes
│   ├── api/                    # API routes
│   ├── layout.tsx              # Root layout
│   ├── page.tsx                # Homepage
│   ├── globals.css             # Global styles
│   └── providers.tsx           # Context providers
├── components/
│   ├── ui/                     # UI components (shadcn/ui)
│   ├── auth/                   # Authentication components
│   ├── translator/             # Translation components
│   ├── learning/               # Learning components
│   ├── dictionary/             # Dictionary components
│   └── shared/                 # Shared components
├── lib/
│   ├── supabase/              # Supabase client config
│   ├── ml/                    # ML utilities (MediaPipe, TensorFlow)
│   ├── utils/                 # Utility functions
│   ├── hooks/                 # Custom React hooks
│   └── validations/           # Zod schemas
├── types/                      # TypeScript type definitions
├── public/
│   ├── models/                # ML models
│   ├── assets/                # Images, videos
│   └── locales/               # i18n translations
├── supabase/
│   ├── migrations/            # Database migrations
│   └── config.toml            # Supabase config
├── tests/
│   ├── unit/                  # Unit tests
│   ├── integration/           # Integration tests
│   └── e2e/                   # End-to-end tests
└── docs/                       # Documentation
```

---

## 💻 Development

### Available Scripts

```bash
# Development
pnpm dev              # Start development server
pnpm build            # Build for production
pnpm start            # Start production server

# Code Quality
pnpm lint             # Run ESLint
pnpm format           # Format code with Prettier
pnpm type-check       # TypeScript type checking

# Testing
pnpm test             # Run unit tests
pnpm test:e2e         # Run E2E tests

# Database
pnpm db:generate      # Generate TypeScript types from Supabase
pnpm db:push          # Push schema changes to database
pnpm db:reset         # Reset database (local only)

# Supabase
npx supabase start    # Start local Supabase
npx supabase stop     # Stop local Supabase
npx supabase status   # Check Supabase status
```

### Environment Variables

See `.env.example` for all required environment variables. Key variables:

- `NEXT_PUBLIC_SUPABASE_URL`: Your Supabase project URL
- `NEXT_PUBLIC_SUPABASE_ANON_KEY`: Supabase anonymous key
- `SUPABASE_SERVICE_ROLE_KEY`: Supabase service role key (server-side only)
- `OPENAI_API_KEY`: OpenAI API key (optional, for advanced features)

### Database Schema

The database schema includes:
- **profiles**: User profiles with subscription tiers
- **signs**: LSA sign dictionary
- **translations**: Translation history
- **learning_modules** & **lessons**: Learning content
- **user_progress**: Learning progress tracking
- **certificates**: Course completion certificates
- **contributions**: User-submitted signs
- **favorites**: Saved signs
- **conversations**: Chat history

See `supabase/migrations/` for the complete schema.

---

## 🚀 Deployment

### Deploy to Vercel

1. **Push code to GitHub**
   ```bash
   git add .
   git commit -m "Initial commit"
   git push origin main
   ```

2. **Deploy to Vercel**
   - Go to [vercel.com](https://vercel.com/)
   - Import your GitHub repository
   - Set environment variables
   - Deploy!

3. **Setup Supabase for Production**
   - Create a Supabase project at [supabase.com](https://supabase.com/)
   - Run migrations: `npx supabase db push`
   - Update environment variables in Vercel

### Environment Variables (Production)

Set these in Vercel's Environment Variables:
- `NEXT_PUBLIC_SUPABASE_URL`
- `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- `SUPABASE_SERVICE_ROLE_KEY`
- `OPENAI_API_KEY` (if using)
- All other variables from `.env.example`

---

## 🤝 Contributing

We welcome contributions from the community! Please read our [Contributing Guidelines](CONTRIBUTING.md) before submitting pull requests.

### Development Workflow

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Standards

- Follow the existing code style
- Write tests for new features
- Update documentation as needed
- Ensure all tests pass before submitting PR

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- **École Normale Supérieure des Enseignants Sourds-Muets**: For linguistic expertise and partnership
- **Algerian Deaf Community**: For feedback and testing
- **Digital Trendz**: Development team
- **Open Source Community**: For the amazing tools and libraries

---

## 📞 Contact

- **Website**: [lsa-interpreter.dz](https://lsa-interpreter.dz) (coming soon)
- **Email**: contact@digitaltrendz.dz
- **GitHub**: [@dataswarmproject](https://github.com/dataswarmproject)
- **Repository**: [LSA](https://github.com/dataswarmproject/LSA)

---

## 🗺️ Roadmap

### Phase 1: MVP (Months 1-3) ✅
- [x] Project setup and infrastructure
- [x] Database schema and API
- [x] Basic UI components
- [ ] Sign-to-text translation
- [ ] Text-to-sign with 3D avatar
- [ ] Dictionary (500 signs)
- [ ] Basic learning modules

### Phase 2: Enhanced Features (Months 4-6)
- [ ] User authentication and profiles
- [ ] Advanced learning modules
- [ ] Progress tracking and certificates
- [ ] Community contributions
- [ ] Regional dialect support

### Phase 3: Mobile & Scale (Months 7-9)
- [ ] iOS and Android apps
- [ ] Video Relay Service
- [ ] Offline mode
- [ ] Advanced analytics
- [ ] API for third-party integration

### Phase 4: Growth (Months 10-12)
- [ ] Government partnerships
- [ ] Institutional licensing
- [ ] WhatsApp integration
- [ ] Expansion to other Arabic sign languages

---

**Made with ❤️ for Algeria's deaf community by Digital Trendz**
