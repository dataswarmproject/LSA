import Link from 'next/link';
import { Button } from '@/components/ui/button';
import {
  HandMetal,
  Sparkles,
  GraduationCap,
  Users,
  Globe,
  ArrowLeft,
} from 'lucide-react';

export default function HomePage() {
  return (
    <div className="flex min-h-screen flex-col">
      {/* Hero Section */}
      <main className="flex-1">
        {/* Navigation */}
        <nav className="border-b bg-background/95 backdrop-blur supports-[backdrop-filter]:bg-background/60">
          <div className="container flex h-16 items-center justify-between">
            <div className="flex items-center gap-2">
              <HandMetal className="h-6 w-6 text-primary" />
              <span className="text-xl font-bold">LSA Interpreter</span>
            </div>
            <div className="flex items-center gap-4">
              <Link href="/login">
                <Button variant="ghost">تسجيل الدخول</Button>
              </Link>
              <Link href="/register">
                <Button>ابدأ مجاناً</Button>
              </Link>
            </div>
          </div>
        </nav>

        {/* Hero Content */}
        <section className="container flex flex-col items-center gap-8 py-20 text-center md:py-32">
          <div className="flex items-center gap-2 rounded-full border bg-muted px-4 py-2 text-sm">
            <Sparkles className="h-4 w-4" />
            <span>أول منصة ذكاء اصطناعي لترجمة لغة الإشارة الجزائرية</span>
          </div>

          <h1 className="max-w-4xl text-4xl font-bold tracking-tight sm:text-5xl md:text-6xl lg:text-7xl">
            التواصل بلا حدود
            <br />
            <span className="text-primary">مع لغة الإشارة الجزائرية</span>
          </h1>

          <p className="max-w-2xl text-lg text-muted-foreground md:text-xl">
            منصة مدعومة بالذكاء الاصطناعي لترجمة لغة الإشارة الجزائرية في الوقت
            الفعلي، تعلم اللغة، وبناء مجتمع أكثر شمولاً للجميع
          </p>

          <div className="flex flex-col gap-4 sm:flex-row">
            <Link href="/register">
              <Button size="lg" className="text-lg">
                ابدأ الترجمة الآن
                <ArrowLeft className="mr-2 h-5 w-5" />
              </Button>
            </Link>
            <Link href="/dictionary">
              <Button size="lg" variant="outline" className="text-lg">
                استكشف القاموس
              </Button>
            </Link>
          </div>

          <div className="mt-8 flex flex-wrap items-center justify-center gap-8 text-sm text-muted-foreground">
            <div className="flex items-center gap-2">
              <Users className="h-4 w-4" />
              <span>10,000+ مستخدم</span>
            </div>
            <div className="flex items-center gap-2">
              <HandMetal className="h-4 w-4" />
              <span>500+ إشارة</span>
            </div>
            <div className="flex items-center gap-2">
              <GraduationCap className="h-4 w-4" />
              <span>50+ درس تعليمي</span>
            </div>
            <div className="flex items-center gap-2">
              <Globe className="h-4 w-4" />
              <span>48 ولاية</span>
            </div>
          </div>
        </section>

        {/* Features Section */}
        <section className="border-t bg-muted/50 py-20">
          <div className="container">
            <div className="text-center">
              <h2 className="text-3xl font-bold tracking-tight md:text-4xl">
                ميزات قوية للجميع
              </h2>
              <p className="mt-4 text-lg text-muted-foreground">
                منصة شاملة لترجمة وتعلم لغة الإشارة الجزائرية
              </p>
            </div>

            <div className="mt-16 grid gap-8 md:grid-cols-2 lg:grid-cols-3">
              <FeatureCard
                icon={<HandMetal className="h-8 w-8" />}
                title="ترجمة فورية"
                description="ترجمة لغة الإشارة إلى نص والعكس في الوقت الفعلي باستخدام الذكاء الاصطناعي"
              />
              <FeatureCard
                icon={<GraduationCap className="h-8 w-8" />}
                title="دروس تفاعلية"
                description="تعلم لغة الإشارة الجزائرية من خلال دروس منظمة مع تتبع التقدم والشهادات"
              />
              <FeatureCard
                icon={<Globe className="h-8 w-8" />}
                title="قاموس شامل"
                description="أكثر من 500 إشارة مع فيديوهات توضيحية ونماذج ثلاثية الأبعاد"
              />
              <FeatureCard
                icon={<Users className="h-8 w-8" />}
                title="مجتمع نشط"
                description="انضم إلى مجتمع من المتعلمين والمترجمين والصم"
              />
              <FeatureCard
                icon={<Sparkles className="h-8 w-8" />}
                title="ذكاء اصطناعي متقدم"
                description="تقنية ML & AI متطورة للتعرف الدقيق على الإشارات"
              />
              <FeatureCard
                icon={<HandMetal className="h-8 w-8" />}
                title="نموذج ثلاثي الأبعاد"
                description="مترجم افتراضي بتقنية 3D لعرض الإشارات بوضوح"
              />
            </div>
          </div>
        </section>

        {/* CTA Section */}
        <section className="border-t py-20">
          <div className="container text-center">
            <h2 className="text-3xl font-bold tracking-tight md:text-4xl">
              هل أنت مستعد للبدء؟
            </h2>
            <p className="mt-4 text-lg text-muted-foreground">
              انضم إلى آلاف المستخدمين الذين يتواصلون بلا حدود
            </p>
            <div className="mt-8 flex flex-col items-center gap-4 sm:flex-row sm:justify-center">
              <Link href="/register">
                <Button size="lg" className="text-lg">
                  سجل مجاناً
                  <ArrowLeft className="mr-2 h-5 w-5" />
                </Button>
              </Link>
              <Link href="/learning">
                <Button size="lg" variant="outline" className="text-lg">
                  ابدأ التعلم
                </Button>
              </Link>
            </div>
          </div>
        </section>
      </main>

      {/* Footer */}
      <footer className="border-t bg-muted/50 py-8">
        <div className="container">
          <div className="flex flex-col items-center justify-between gap-4 md:flex-row">
            <div className="flex items-center gap-2">
              <HandMetal className="h-5 w-5 text-primary" />
              <span className="font-semibold">LSA Interpreter</span>
            </div>
            <p className="text-sm text-muted-foreground">
              © 2024 Digital Trendz. جميع الحقوق محفوظة.
            </p>
            <div className="flex gap-4 text-sm">
              <Link href="/privacy" className="hover:text-primary">
                سياسة الخصوصية
              </Link>
              <Link href="/terms" className="hover:text-primary">
                شروط الاستخدام
              </Link>
              <Link href="/contact" className="hover:text-primary">
                اتصل بنا
              </Link>
            </div>
          </div>
        </div>
      </footer>
    </div>
  );
}

function FeatureCard({
  icon,
  title,
  description,
}: {
  icon: React.ReactNode;
  title: string;
  description: string;
}) {
  return (
    <div className="group relative rounded-lg border bg-background p-6 transition-all hover:border-primary hover:shadow-lg">
      <div className="mb-4 inline-flex rounded-lg bg-primary/10 p-3 text-primary group-hover:bg-primary group-hover:text-primary-foreground">
        {icon}
      </div>
      <h3 className="mb-2 text-xl font-semibold">{title}</h3>
      <p className="text-muted-foreground">{description}</p>
    </div>
  );
}
