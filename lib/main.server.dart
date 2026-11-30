library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'main.server.options.dart';

const _defaultTitle = 'Sebastian Klaiber — Flutter Developer & Creator of TasteBuddy';
const _defaultDescription =
    'Personal site of Sebastian Klaiber, independent Flutter developer and creator of TasteBuddy (taste-buddy.app) — collect recipes, plan meals, and build shopping lists.';
const _ogImageUrl = 'https://klaiber.app/images/og-klaiber-tastebuddy.jpg';
const _ogImageAlt = 'TasteBuddy recipe organizer and meal planner app by Sebastian Klaiber';

void main() {
  Jaspr.initializeApp(
    options: ServerOptions(
      clients: defaultServerOptions.clients,
      styles: defaultServerOptions.styles,
    ),
  );

  runApp(
    Document(
      title: _defaultTitle,
      lang: 'en',
      meta: {
        'robots': 'index, follow',
        'author': 'Sebastian Klaiber',
        'theme-color': '#FAFBF9',
        'description': _defaultDescription,
        'twitter:card': 'summary_large_image',
        'twitter:title': _defaultTitle,
        'twitter:description': _defaultDescription,
        'twitter:image': _ogImageUrl,
        'twitter:image:alt': _ogImageAlt,
      },
      head: [
        const link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
        const link(
          rel: 'preconnect',
          href: 'https://fonts.gstatic.com',
          attributes: {'crossorigin': ''},
        ),
        const link(
          rel: 'stylesheet',
          href:
              'https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;500&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap',
        ),
        const link(rel: 'icon', type: 'image/svg+xml', href: '/favicon.svg'),
        const link(rel: 'manifest', href: '/site.webmanifest'),
        const meta(attributes: {'property': 'og:type', 'content': 'website'}),
        const meta(attributes: {'property': 'og:site_name', 'content': 'Sebastian Klaiber — klaiber.app'}),
        const meta(attributes: {'property': 'og:locale', 'content': 'en_US'}),
        const meta(attributes: {'property': 'og:image', 'content': _ogImageUrl}),
        const meta(attributes: {'property': 'og:image:type', 'content': 'image/jpeg'}),
        const meta(attributes: {'property': 'og:image:width', 'content': '1200'}),
        const meta(attributes: {'property': 'og:image:height', 'content': '630'}),
        const meta(attributes: {'property': 'og:image:alt', 'content': _ogImageAlt}),
      ],
      body: const App(),
    ),
  );
}
