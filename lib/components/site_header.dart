import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../constants/theme.dart';

class SiteHeader extends StatelessComponent {
  const SiteHeader({super.key});

  @override
  Component build(BuildContext context) {
    final activePath = context.url;

    return header(classes: 'site-header', [
      div(classes: 'site-header-inner', [
        Link(
          to: '/',
          classes: 'wordmark',
          children: [
            span(classes: 'wordmark-dot', attributes: {'aria-hidden': 'true'}, []),
            span([.text('klaiber.app')]),
          ],
        ),
        nav(
          classes: 'site-nav',
          attributes: {'aria-label': 'Primary navigation'},
          [
            a(
              href: 'https://taste-buddy.app',
              target: Target.blank,
              classes: 'nav-link nav-link-accent',
              attributes: {'rel': 'noopener noreferrer'},
              [.text('TasteBuddy')],
            ),
            a(
              href: 'https://github.com/SebastianKlaiber',
              target: Target.blank,
              classes: 'nav-link',
              attributes: {'rel': 'noopener noreferrer'},
              [.text('GitHub')],
            ),
            Link(
              to: '/privacy',
              classes: activePath == '/privacy' ? 'nav-link active' : 'nav-link',
              child: .text('Privacy'),
            ),
          ],
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.site-header', [
      css('&').styles(
        width: 100.percent,
      ),
      css('.site-header-inner').styles(
        display: .flex,
        width: 100.percent,
        maxWidth: 960.px,
        padding: .symmetric(vertical: 20.px, horizontal: 24.px),
        margin: .symmetric(horizontal: .auto),
        justifyContent: .spaceBetween,
        alignItems: .center,
        gap: Gap.all(16.px),
      ),
      css('.wordmark', [
        css('&').styles(
          display: .inlineFlex,
          alignItems: .center,
          gap: Gap.all(10.px),
          color: textPrimary,
          fontSize: 1.rem,
          fontWeight: .w700,
          letterSpacing: (-0.02).em,
        ),
        css('.wordmark-dot').styles(
          display: .inlineBlock,
          width: 9.px,
          height: 9.px,
          radius: .all(.circular(999.px)),
          shadow: BoxShadow(offsetX: 0.px, offsetY: 0.px, spread: 4.px, color: accentTintBg),
          backgroundColor: accentBrand,
        ),
      ]),
      css('.site-nav', [
        css('&').styles(
          display: .flex,
          alignItems: .center,
          gap: Gap.all(20.px),
        ),
        css('.nav-link', [
          css('&').styles(
            transition: const Transition('color', duration: Duration(milliseconds: 150)),
            color: textSecondary,
            fontSize: 0.9.rem,
            fontWeight: .w500,
          ),
          css('&:hover').styles(
            color: textPrimary,
          ),
          css('&.active').styles(
            color: textPrimary,
            fontWeight: .w600,
          ),
          css('&.nav-link-accent').styles(
            color: accentPrimary,
            fontWeight: .w600,
          ),
          css('&.nav-link-accent:hover').styles(
            color: accentPrimaryHover,
          ),
        ]),
      ]),
    ]),
    css.media(
      MediaQuery.all(maxWidth: 640.px),
      [
        css('.site-header', [
          css('.site-header-inner').styles(
            padding: .symmetric(vertical: 16.px, horizontal: 16.px),
          ),
          css('.site-nav').styles(
            gap: Gap.all(14.px),
          ),
        ]),
      ],
    ),
  ];
}
