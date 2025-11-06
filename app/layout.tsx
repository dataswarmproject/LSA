import type { Metadata } from 'next';
import './globals.css';
import { Providers } from './providers';

export const metadata: Metadata = {
  title: 'LSA Interpreter - مترجم لغة الإشارة الجزائرية',
  description:
    "AI-Powered Algerian Sign Language Interpreter - Algeria's first intelligent platform for LSA translation, learning, and communication accessibility.",
  keywords: [
    'LSA',
    'Algerian Sign Language',
    'لغة الإشارة الجزائرية',
    'sign language',
    'accessibility',
    'AI translator',
    'deaf community',
    'Algeria',
  ],
  authors: [{ name: 'Digital Trendz' }],
  creator: 'Digital Trendz',
  publisher: 'Digital Trendz',
  robots: 'index, follow',
  openGraph: {
    type: 'website',
    locale: 'ar_DZ',
    alternateLocale: ['fr_DZ', 'en_US'],
    url: process.env.NEXT_PUBLIC_APP_URL || 'http://localhost:3000',
    title: 'LSA Interpreter - مترجم لغة الإشارة الجزائرية',
    description:
      "Algeria's first AI-powered sign language interpreter for the deaf community",
    siteName: 'LSA Interpreter',
  },
  twitter: {
    card: 'summary_large_image',
    title: 'LSA Interpreter - مترجم لغة الإشارة الجزائرية',
    description:
      "Algeria's first AI-powered sign language interpreter for the deaf community",
  },
  viewport: {
    width: 'device-width',
    initialScale: 1,
    maximumScale: 5,
  },
  themeColor: [
    { media: '(prefers-color-scheme: light)', color: '#ffffff' },
    { media: '(prefers-color-scheme: dark)', color: '#0f172a' },
  ],
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="ar" dir="rtl" suppressHydrationWarning>
      <body className="font-arabic antialiased">
        <Providers>{children}</Providers>
      </body>
    </html>
  );
}
