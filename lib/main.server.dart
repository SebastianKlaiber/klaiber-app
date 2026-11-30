library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'constants/theme.dart';
import 'main.server.options.dart';

void main() {
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  runApp(
    Document(
      title: 'Sebastian Klaiber — Flutter Developer & Creator of TasteBuddy',
      lang: 'en',
      meta: {
        'description':
            'Personal site of Sebastian Klaiber, independent Flutter developer and creator of TasteBuddy (taste-buddy.app) — collect recipes, plan meals, and build shopping lists.',
        'theme-color': '#FAFBF9',
        'og:type': 'website',
        'og:url': 'https://klaiber.app/',
        'og:title': 'Sebastian Klaiber — Flutter Developer & Creator of TasteBuddy',
        'og:description':
            'Crafting calm, fast cross-platform apps with Flutter and Dart. Explore TasteBuddy at taste-buddy.app.',
        'og:image': 'https://klaiber.app/images/tastebuddy_icon.png',
        'twitter:card': 'summary',
        'twitter:title': 'Sebastian Klaiber — Flutter Developer & Creator of TasteBuddy',
        'twitter:description':
            'Crafting calm, fast cross-platform apps with Flutter and Dart. Explore TasteBuddy at taste-buddy.app.',
        'twitter:image': 'https://klaiber.app/images/tastebuddy_icon.png',
      },
      head: [
        const link(rel: 'icon', type: 'image/svg+xml', href: '/favicon.svg'),
        const link(rel: 'canonical', href: 'https://klaiber.app/'),
      ],
      styles: globalStyles,
      body: const App(),
    ),
  );
}
