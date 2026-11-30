import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/site_footer.dart';
import 'components/site_header.dart';
import 'pages/home.dart';
import 'pages/privacy.dart';

class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'page-shell', [
      const SiteHeader(),
      main_(classes: 'page-main', [
        Router(routes: [
          Route(
            path: '/',
            title: 'Sebastian Klaiber — Flutter Developer & Creator of TasteBuddy',
            settings: RouteSettings(
              priority: 1.0,
              changeFreq: ChangeFreq.monthly,
            ),
            builder: (context, state) => const HomePage(),
          ),
          Route(
            path: '/privacy',
            title: 'Privacy Policy — Sebastian Klaiber',
            settings: RouteSettings(
              priority: 0.3,
              changeFreq: ChangeFreq.yearly,
            ),
            builder: (context, state) => const PrivacyPage(),
          ),
        ]),
      ]),
      const SiteFooter(),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.page-shell', [
      css('&').styles(
        display: .flex,
        minHeight: 100.vh,
        flexDirection: .column,
      ),
      css('.page-main').styles(
        display: .flex,
        flexDirection: .column,
        flex: const Flex(grow: 1),
      ),
    ]),
  ];
}
