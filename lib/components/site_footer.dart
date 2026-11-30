import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../constants/theme.dart';

class SiteFooter extends StatelessComponent {
  const SiteFooter({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'site-footer', [
      div(classes: 'site-footer-inner', [
        p(classes: 'footer-copy', [
          .text('© 2026 Sebastian Klaiber · Built with Dart & Jaspr'),
        ]),
        nav(
          classes: 'footer-links',
          attributes: {'aria-label': 'Footer navigation'},
          [
            a(
              href: 'https://taste-buddy.app',
              target: Target.blank,
              classes: 'footer-link',
              attributes: {'rel': 'noopener noreferrer'},
              [.text('taste-buddy.app')],
            ),
            a(
              href: 'mailto:sebastian@klaiber.app',
              classes: 'footer-link',
              [.text('Contact')],
            ),
            Link(to: '/privacy', classes: 'footer-link', child: .text('Privacy')),
          ],
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.site-footer', [
      css('&').styles(
        width: 100.percent,
        margin: .only(top: .auto),
      ),
      css('.site-footer-inner').styles(
        display: .flex,
        width: 100.percent,
        maxWidth: 960.px,
        padding: .only(top: 28.px, left: 24.px, right: 24.px, bottom: 40.px),
        margin: .symmetric(horizontal: .auto),
        border: const Border.only(top: BorderSide(color: borderSubtle, width: Unit.pixels(1))),
        flexWrap: .wrap,
        justifyContent: .spaceBetween,
        alignItems: .center,
        gap: Gap.all(12.px),
      ),
      css('.footer-copy').styles(
        margin: .zero,
        color: textMuted,
        fontSize: 0.85.rem,
        fontWeight: .w500,
      ),
      css('.footer-links', [
        css('&').styles(
          display: .flex,
          flexWrap: .wrap,
          alignItems: .center,
          gap: Gap.all(20.px),
        ),
        css('.footer-link', [
          css('&').styles(
            transition: const Transition('color', duration: Duration(milliseconds: 150)),
            color: textSecondary,
            fontSize: 0.85.rem,
            fontWeight: .w500,
          ),
          css('&:hover').styles(
            color: accentPrimary,
          ),
        ]),
      ]),
    ]),
    css.media(
      MediaQuery.all(maxWidth: 640.px),
      [
        css('.site-footer', [
          css('.site-footer-inner').styles(
            padding: .only(top: 24.px, left: 16.px, right: 16.px, bottom: 32.px),
            flexDirection: .column,
            alignItems: .start,
          ),
        ]),
      ],
    ),
  ];
}
