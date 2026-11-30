import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/theme.dart';

class HomePage extends StatelessComponent {
  const HomePage({super.key});

  static const _homeTitle = 'Sebastian Klaiber — Flutter Developer & Creator of TasteBuddy';
  static const _homeDescription =
      'Personal site of Sebastian Klaiber, independent Flutter developer and creator of TasteBuddy (taste-buddy.app) — collect recipes, plan meals, and build shopping lists.';

  static final String _structuredDataJson = jsonEncode({
    '@context': 'https://schema.org',
    '@graph': [
      {
        '@type': 'Person',
        '@id': 'https://klaiber.app/#person',
        'name': 'Sebastian Klaiber',
        'jobTitle': 'Independent Flutter Developer',
        'url': 'https://klaiber.app/',
        'email': 'mailto:sebastian@klaiber.app',
        'sameAs': [
          'https://github.com/SebastianKlaiber',
          'https://taste-buddy.app/',
        ],
      },
      {
        '@type': 'WebSite',
        '@id': 'https://klaiber.app/#website',
        'name': 'Sebastian Klaiber — klaiber.app',
        'url': 'https://klaiber.app/',
        'inLanguage': 'en',
        'author': {'@id': 'https://klaiber.app/#person'},
      },
      {
        '@type': 'SoftwareApplication',
        '@id': 'https://klaiber.app/#tastebuddy',
        'name': 'TasteBuddy',
        'url': 'https://taste-buddy.app/',
        'applicationCategory': 'LifestyleApplication',
        'operatingSystem': 'iOS, Android, Web',
        'description':
            'Recipe organizer, weekly meal planner, and shopping list app for iOS, Android, and web.',
        'author': {'@id': 'https://klaiber.app/#person'},
        'creator': {'@id': 'https://klaiber.app/#person'},
        'image': 'https://klaiber.app/images/og-klaiber-tastebuddy.jpg',
        'downloadUrl': 'https://apps.apple.com/app/apple-store/id6554007741',
        'sameAs': [
          'https://taste-buddy.app/',
          'https://apps.apple.com/app/apple-store/id6554007741',
          'https://play.google.com/store/apps/details?id=app.tastebuddy',
        ],
        'offers': {
          '@type': 'Offer',
          'price': '0',
          'priceCurrency': 'EUR',
        },
      },
    ],
  });

  @override
  Component build(BuildContext context) {
    return div(classes: 'home-container', [
      Document.head(
        children: [
          const link(id: 'canonical-url', rel: 'canonical', href: 'https://klaiber.app/'),
          const meta(id: 'og-url', attributes: {'property': 'og:url', 'content': 'https://klaiber.app/'}),
          const meta(id: 'og-title', attributes: {'property': 'og:title', 'content': _homeTitle}),
          const meta(id: 'og-description', attributes: {'property': 'og:description', 'content': _homeDescription}),
          script(
            id: 'jsonld-schema',
            attributes: {'type': 'application/ld+json'},
            content: _structuredDataJson,
          ),
        ],
      ),
      section(classes: 'hero', [
        span(classes: 'hero-eyebrow', [
          .text('Independent Flutter Developer · Germany'),
        ]),
        h1(classes: 'hero-title', [
          .text('Sebastian Klaiber'),
        ]),
        p(classes: 'hero-lead', [
          .text(
            'Crafting calm, fast cross-platform apps with Flutter and Dart — built for iOS, Android, and the web.',
          ),
        ]),
        div(classes: 'hero-meta', [
          span([.text('Flutter & Dart')]),
          span(classes: 'meta-sep', attributes: {'aria-hidden': 'true'}, [.text('·')]),
          span([.text('iOS, Android & Web')]),
          span(classes: 'meta-sep', attributes: {'aria-hidden': 'true'}, [.text('·')]),
          span([
            .text('Creator of '),
            a(
              href: 'https://taste-buddy.app',
              target: Target.blank,
              classes: 'meta-link',
              attributes: {'rel': 'noopener'},
              [.text('TasteBuddy')],
            ),
          ]),
        ]),
      ]),
      section(
        classes: 'spotlight-section',
        attributes: {'aria-labelledby': 'tastebuddy-heading'},
        [
          article(classes: 'spotlight-card', [
            div(classes: 'spotlight-content', [
              div(classes: 'app-identity', [
                div(classes: 'app-squircle', [
                  img(
                    src: '/images/tastebuddy_icon.png',
                    alt: 'TasteBuddy app icon',
                    width: 68,
                    height: 68,
                    classes: 'app-squircle-img',
                    attributes: {'decoding': 'async'},
                  ),
                ]),
                div(classes: 'app-badge-stack', [
                  span(classes: 'flagship-pill', [.text('Flagship App')]),
                  span(classes: 'platform-mono', [.text('iOS · Android · Web')]),
                ]),
              ]),
              h2(id: 'tastebuddy-heading', classes: 'spotlight-title', [
                .text('TasteBuddy'),
              ]),
              p(classes: 'spotlight-pitch', [
                .text(
                  'Your calm kitchen companion — collect recipes from TikTok, Instagram, websites, and screenshots, '
                  'plan weekly meals, and turn plans into tidy shopping lists.',
                ),
              ]),
              div(classes: 'feature-chips', [
                _chip(
                  label: 'Recipe Organizer',
                  iconPath: 'M4 19.5v-15A2.5 2.5 0 0 1 6.5 2H20v20H6.5a2.5 2.5 0 0 1 0-5H20',
                ),
                _chip(
                  label: 'Meal Planner',
                  iconPath: 'M8 2v4M16 2v4M3 10h18M5 4h14a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2z',
                ),
                _chip(
                  label: 'Shopping Lists',
                  iconPath: 'M9 11l3 3L22 4M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11',
                ),
              ]),
              div(classes: 'spotlight-actions', [
                a(
                  href: 'https://taste-buddy.app',
                  target: Target.blank,
                  classes: 'btn-primary-pill',
                  attributes: {'rel': 'noopener'},
                  [
                    span([.text('Visit taste-buddy.app')]),
                    span(classes: 'cta-arrow', attributes: {'aria-hidden': 'true'}, [.text('↗')]),
                  ],
                ),
                div(classes: 'store-links', [
                  a(
                    href: 'https://apps.apple.com/app/apple-store/id6554007741',
                    target: Target.blank,
                    classes: 'btn-store-pill',
                    attributes: {'rel': 'noopener noreferrer'},
                    [.text('App Store')],
                  ),
                  a(
                    href: 'https://play.google.com/store/apps/details?id=app.tastebuddy',
                    target: Target.blank,
                    classes: 'btn-store-pill',
                    attributes: {'rel': 'noopener noreferrer'},
                    [.text('Google Play')],
                  ),
                ]),
              ]),
            ]),
            div(classes: 'spotlight-stage', [
              div(classes: 'device-frame', [
                img(
                  src: '/images/tastebuddy_preview.webp',
                  alt: 'TasteBuddy recipes screen on iOS',
                  width: 660,
                  height: 1434,
                  classes: 'device-screenshot',
                  attributes: {'decoding': 'async', 'fetchpriority': 'high'},
                ),
              ]),
            ]),
          ]),
          div(classes: 'bento-row', [
            _bentoTile(
              title: 'Recipes',
              description:
                  'Save from TikTok, Instagram, food blogs, screenshots, or handwritten cards into one searchable cookbook.',
              iconPath: 'M4 19.5v-15A2.5 2.5 0 0 1 6.5 2H20v20H6.5a2.5 2.5 0 0 1 0-5H20',
            ),
            _bentoTile(
              title: 'Meal Planning',
              description: 'Map out your week in seconds from the recipes you actually want to cook.',
              iconPath: 'M8 2v4M16 2v4M3 10h18M5 4h14a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2z',
            ),
            _bentoTile(
              title: 'Shopping Lists',
              description: 'Turn weekly meal plans into grouped grocery lists ready for the store.',
              iconPath: 'M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4zM3 6h18M16 10a4 4 0 0 1-8 0',
            ),
          ]),
        ],
      ),
      section(classes: 'craft-strip', [
        div(classes: 'craft-copy', [
          span(classes: 'craft-eyebrow', [.text('Craft & Stack')]),
          p(classes: 'craft-note', [
            .text(
              'Independent software focused on speed, clarity, and cross-platform craft. Built for mobile and web '
              'with Flutter, Dart, and Jaspr.',
            ),
          ]),
        ]),
        div(classes: 'links-card', [
          _linkRow(
            label: 'TasteBuddy',
            meta: 'taste-buddy.app',
            href: 'https://taste-buddy.app',
            external: true,
            keepReferrer: true,
          ),
          _linkRow(
            label: 'GitHub',
            meta: '@SebastianKlaiber',
            href: 'https://github.com/SebastianKlaiber',
            external: true,
          ),
          _linkRow(
            label: 'Email',
            meta: 'sebastian@klaiber.app',
            href: 'mailto:sebastian@klaiber.app',
            external: false,
          ),
        ]),
      ]),
    ]);
  }

  static Component _chip({required String label, required String iconPath}) {
    return span(classes: 'feature-chip', [
      svg(
        viewBox: '0 0 24 24',
        width: 14.px,
        height: 14.px,
        attributes: {
          'fill': 'none',
          'stroke': '#549635',
          'stroke-width': '2',
          'stroke-linecap': 'round',
          'stroke-linejoin': 'round',
          'aria-hidden': 'true',
        },
        [path(d: iconPath, const [])],
      ),
      span([.text(label)]),
    ]);
  }

  static Component _bentoTile({
    required String title,
    required String description,
    required String iconPath,
  }) {
    return div(classes: 'bento-tile', [
      div(classes: 'bento-icon-badge', [
        svg(
          viewBox: '0 0 24 24',
          width: 18.px,
          height: 18.px,
          attributes: {
            'fill': 'none',
            'stroke': '#549635',
            'stroke-width': '2',
            'stroke-linecap': 'round',
            'stroke-linejoin': 'round',
            'aria-hidden': 'true',
          },
          [path(d: iconPath, const [])],
        ),
      ]),
      h3(classes: 'bento-title', [.text(title)]),
      p(classes: 'bento-description', [.text(description)]),
    ]);
  }

  static Component _linkRow({
    required String label,
    required String meta,
    required String href,
    required bool external,
    bool keepReferrer = false,
  }) {
    return a(
      href: href,
      target: external ? Target.blank : null,
      classes: 'link-row',
      attributes: external ? {'rel': keepReferrer ? 'noopener' : 'noopener noreferrer'} : null,
      [
        span(classes: 'link-row-label', [.text(label)]),
        span(classes: 'link-row-right', [
          span(classes: 'link-row-meta', [.text(meta)]),
          span(classes: 'link-row-arrow', attributes: {'aria-hidden': 'true'}, [.text('↗')]),
        ]),
      ],
    );
  }

  @css
  static List<StyleRule> get styles => [
    css('.home-container', [
      css('&').styles(
        display: .flex,
        width: 100.percent,
        maxWidth: 960.px,
        padding: .only(top: 40.px, left: 24.px, right: 24.px, bottom: 72.px),
        margin: .symmetric(horizontal: .auto),
        flexDirection: .column,
      ),
      css('.hero', [
        css('&').styles(
          display: .flex,
          padding: .only(top: 16.px, bottom: 44.px),
          flexDirection: .column,
          alignItems: .start,
        ),
        css('.hero-eyebrow').styles(
          display: .inlineFlex,
          padding: .symmetric(vertical: 5.px, horizontal: 11.px),
          margin: .only(bottom: 18.px),
          border: const Border.all(color: borderSubtle, width: Unit.pixels(1)),
          radius: .all(.circular(999.px)),
          color: textSecondary,
          fontFamily: fontMono,
          fontSize: 12.px,
          fontWeight: .w500,
          textTransform: .upperCase,
          letterSpacing: 0.06.em,
          lineHeight: 1.2.em,
          backgroundColor: bgSurfaceMuted,
        ),
        css('.hero-title').styles(
          margin: .only(top: .zero, bottom: 16.px),
          color: textPrimary,
          fontSize: 3.25.rem,
          fontWeight: .w700,
          letterSpacing: (-0.03).em,
          lineHeight: 1.08.em,
          raw: {'font-size': 'clamp(2.25rem, 4.5vw, 3.25rem)'},
        ),
        css('.hero-lead').styles(
          maxWidth: const Unit.expression('58ch'),
          margin: .only(top: .zero, bottom: 20.px),
          color: textSecondary,
          fontSize: 1.125.rem,
          fontWeight: .w400,
          letterSpacing: (-0.005).em,
          lineHeight: 1.6.em,
        ),
        css('.hero-meta', [
          css('&').styles(
            display: .flex,
            flexWrap: .wrap,
            alignItems: .center,
            gap: Gap.row(6.px),
            color: textMuted,
            fontFamily: fontMono,
            fontSize: 13.px,
            fontWeight: .w500,
          ),
          css('.meta-sep').styles(
            margin: .symmetric(horizontal: 10.px),
            color: borderHover,
          ),
          css('.meta-link', [
            css('&').styles(
              color: accentPrimary,
              textDecoration: const TextDecoration(line: .underline),
            ),
            css('&:hover').styles(
              color: accentPrimaryHover,
            ),
          ]),
        ]),
      ]),
      css('.spotlight-card', [
        css('&').styles(
          display: .grid,
          border: const Border.all(color: borderSubtle, width: Unit.pixels(1)),
          radius: .all(.circular(24.px)),
          overflow: .hidden,
          shadow: BoxShadow.combine([
            BoxShadow(offsetX: 0.px, offsetY: 1.px, blur: 2.px, color: const Color('#141a130a')),
            BoxShadow(offsetX: 0.px, offsetY: 12.px, blur: 32.px, spread: (-12).px, color: const Color('#141a1312')),
          ]),
          gridTemplate: GridTemplate(
            columns: GridTracks([
              GridTrack(TrackSize.fr(1.15)),
              GridTrack(TrackSize.fr(1)),
            ]),
          ),
          backgroundColor: bgSurface,
        ),
        css('.spotlight-content').styles(
          display: .flex,
          padding: .symmetric(vertical: 38.px, horizontal: 40.px),
          flexDirection: .column,
          justifyContent: .center,
          alignItems: .start,
        ),
        css('.app-identity').styles(
          display: .flex,
          margin: .only(bottom: 20.px),
          alignItems: .center,
          gap: Gap.all(14.px),
        ),
        css('.app-squircle').styles(
          width: 68.px,
          height: 68.px,
          border: const Border.all(color: Color('#141a1314'), width: Unit.pixels(1)),
          radius: .all(.circular(16.px)),
          overflow: .hidden,
          shadow: BoxShadow(offsetX: 0.px, offsetY: 8.px, blur: 20.px, spread: (-6).px, color: const Color('#5496354d')),
          flex: const Flex(shrink: 0),
          backgroundColor: bgSurface,
        ),
        css('.app-squircle-img').styles(
          width: 100.percent,
          height: 100.percent,
          raw: {'object-fit': 'cover'},
        ),
        css('.app-badge-stack').styles(
          display: .flex,
          flexDirection: .column,
          alignItems: .start,
          gap: Gap.all(6.px),
        ),
        css('.flagship-pill').styles(
          display: .inlineFlex,
          padding: .symmetric(vertical: 4.px, horizontal: 10.px),
          radius: .all(.circular(999.px)),
          color: accentTintText,
          fontFamily: fontMono,
          fontSize: 11.px,
          fontWeight: .w500,
          textTransform: .upperCase,
          letterSpacing: 0.06.em,
          lineHeight: 1.2.em,
          backgroundColor: accentTintBg,
        ),
        css('.platform-mono').styles(
          color: textMuted,
          fontFamily: fontMono,
          fontSize: 12.px,
          fontWeight: .w400,
        ),
        css('.spotlight-title').styles(
          margin: .only(top: .zero, bottom: 10.px),
          color: textPrimary,
          fontSize: 1.875.rem,
          fontWeight: .w700,
          letterSpacing: (-0.02).em,
          lineHeight: 1.18.em,
          raw: {'font-size': 'clamp(1.6rem, 2.5vw, 1.95rem)'},
        ),
        css('.spotlight-pitch').styles(
          margin: .only(top: .zero, bottom: 20.px),
          color: textSecondary,
          fontSize: 15.px,
          fontWeight: .w400,
          lineHeight: 1.6.em,
        ),
        css('.feature-chips', [
          css('&').styles(
            display: .flex,
            margin: .only(bottom: 26.px),
            flexWrap: .wrap,
            gap: Gap.all(8.px),
          ),
          css('.feature-chip').styles(
            display: .inlineFlex,
            padding: .symmetric(vertical: 6.px, horizontal: 11.px),
            radius: .all(.circular(999.px)),
            alignItems: .center,
            gap: Gap.all(6.px),
            color: textPrimary,
            fontSize: 13.px,
            fontWeight: .w500,
            backgroundColor: bgSurfaceMuted,
          ),
        ]),
        css('.spotlight-actions').styles(
          display: .flex,
          width: 100.percent,
          flexDirection: .column,
          alignItems: .start,
          gap: Gap.all(12.px),
        ),
        css('.btn-primary-pill', [
          css('&').styles(
            display: .inlineFlex,
            padding: .symmetric(vertical: 12.px, horizontal: 22.px),
            radius: .all(.circular(9999.px)),
            transition: const Transition('background-color', duration: Duration(milliseconds: 160)),
            justifyContent: .center,
            alignItems: .center,
            gap: Gap.all(8.px),
            color: Colors.white,
            fontSize: 15.px,
            fontWeight: .w600,
            backgroundColor: accentPrimary,
          ),
          css('.cta-arrow').styles(
            display: .inlineBlock,
            transition: const Transition('transform', duration: Duration(milliseconds: 160), curve: Curve.easeOut),
          ),
          css('&:hover', [
            css('&').styles(backgroundColor: accentPrimaryHover),
            css('.cta-arrow').styles(transform: .translate(x: 2.px, y: (-2).px)),
          ]),
        ]),
        css('.store-links', [
          css('&').styles(
            display: .flex,
            flexWrap: .wrap,
            gap: Gap.all(8.px),
          ),
          css('.btn-store-pill', [
            css('&').styles(
              display: .inlineFlex,
              padding: .symmetric(vertical: 8.px, horizontal: 14.px),
              border: const Border.all(color: borderSubtle, width: Unit.pixels(1)),
              radius: .all(.circular(9999.px)),
              transition: const Transition('border-color', duration: Duration(milliseconds: 160)),
              justifyContent: .center,
              alignItems: .center,
              color: textSecondary,
              fontSize: 13.px,
              fontWeight: .w500,
              backgroundColor: bgCanvas,
            ),
            css('&:hover').styles(
              border: const Border.all(color: borderHover, width: Unit.pixels(1)),
              color: textPrimary,
              backgroundColor: bgSurfaceMuted,
            ),
          ]),
        ]),
        css('.spotlight-stage', [
          css('&').styles(
            display: .flex,
            padding: .only(top: 32.px, left: 28.px, right: 28.px),
            border: const Border.only(left: BorderSide(color: borderSubtle, width: Unit.pixels(1))),
            overflow: .hidden,
            justifyContent: .center,
            alignItems: .end,
            backgroundColor: bgAccentWash,
            raw: {
              'background': 'radial-gradient(circle at 70% 25%, #E7F4DA 0%, #F4F8F0 65%, #F8FAF6 100%)',
            },
          ),
          css('.device-frame').styles(
            width: 100.percent,
            maxWidth: 252.px,
            margin: .only(bottom: (-40).px),
            border: const Border.all(color: textPrimary, width: Unit.pixels(6)),
            radius: .all(.circular(30.px)),
            overflow: .hidden,
            shadow: BoxShadow(offsetX: 0.px, offsetY: 18.px, blur: 40.px, spread: (-10).px, color: const Color('#141a1333')),
            backgroundColor: bgSurface,
          ),
          css('.device-screenshot').styles(
            width: 100.percent,
            height: .auto,
          ),
        ]),
      ]),
      css('.bento-row', [
        css('&').styles(
          display: .grid,
          margin: .only(top: 16.px),
          gridTemplate: GridTemplate(
            columns: GridTracks([
              GridTrack.repeat(const TrackRepeat(3), [GridTrack(TrackSize.minmax(TrackSize(Unit.zero), TrackSize.fr(1)))]),
            ]),
          ),
          gap: Gap.all(16.px),
        ),
        css('.bento-tile', [
          css('&').styles(
            padding: .all(22.px),
            border: const Border.all(color: borderSubtle, width: Unit.pixels(1)),
            radius: .all(.circular(18.px)),
            transition: Transition.combine([
              const Transition('transform', duration: Duration(milliseconds: 180)),
              const Transition('border-color', duration: Duration(milliseconds: 180)),
            ]),
            backgroundColor: bgSurface,
          ),
          css('&:hover').styles(
            border: const Border.all(color: borderHover, width: Unit.pixels(1)),
            transform: .translate(y: (-2).px),
          ),
        ]),
        css('.bento-icon-badge').styles(
          display: .inlineFlex,
          width: 36.px,
          height: 36.px,
          margin: .only(bottom: 14.px),
          radius: .all(.circular(10.px)),
          justifyContent: .center,
          alignItems: .center,
          backgroundColor: accentTintBg,
        ),
        css('.bento-title').styles(
          margin: .only(top: .zero, bottom: 6.px),
          color: textPrimary,
          fontSize: 16.px,
          fontWeight: .w600,
          letterSpacing: (-0.01).em,
          lineHeight: 1.3.em,
        ),
        css('.bento-description').styles(
          margin: .zero,
          color: textSecondary,
          fontSize: 14.5.px,
          lineHeight: 1.55.em,
        ),
      ]),
      css('.craft-strip', [
        css('&').styles(
          display: .grid,
          margin: .only(top: 56.px),
          alignItems: .start,
          gridTemplate: GridTemplate(
            columns: GridTracks([
              GridTrack(TrackSize.fr(1.2)),
              GridTrack(TrackSize.fr(1)),
            ]),
          ),
          gap: Gap.all(24.px),
        ),
        css('.craft-copy').styles(
          display: .flex,
          flexDirection: .column,
          alignItems: .start,
          gap: Gap.all(10.px),
        ),
        css('.craft-eyebrow').styles(
          color: textMuted,
          fontFamily: fontMono,
          fontSize: 12.px,
          fontWeight: .w500,
          textTransform: .upperCase,
          letterSpacing: 0.06.em,
        ),
        css('.craft-note').styles(
          maxWidth: const Unit.expression('48ch'),
          margin: .zero,
          color: textSecondary,
          fontSize: 15.px,
          lineHeight: 1.65.em,
        ),
        css('.links-card', [
          css('&').styles(
            display: .flex,
            border: const Border.all(color: borderSubtle, width: Unit.pixels(1)),
            radius: .all(.circular(18.px)),
            overflow: .hidden,
            flexDirection: .column,
            backgroundColor: bgSurface,
          ),
          css('.link-row', [
            css('&').styles(
              display: .flex,
              padding: .symmetric(vertical: 14.px, horizontal: 18.px),
              transition: const Transition('background-color', duration: Duration(milliseconds: 150)),
              justifyContent: .spaceBetween,
              alignItems: .center,
              gap: Gap.all(12.px),
              color: textPrimary,
              fontSize: 14.5.px,
              fontWeight: .w600,
            ),
            css('& + .link-row').styles(
              border: const Border.only(top: BorderSide(color: borderSubtle, width: Unit.pixels(1))),
            ),
            css('.link-row-right').styles(
              display: .inlineFlex,
              alignItems: .center,
              gap: Gap.all(8.px),
              color: textMuted,
              fontFamily: fontMono,
              fontSize: 12.5.px,
              fontWeight: .w400,
            ),
            css('.link-row-arrow').styles(
              display: .inlineBlock,
              transition: const Transition('transform', duration: Duration(milliseconds: 150), curve: Curve.easeOut),
              color: accentPrimary,
            ),
            css('&:hover', [
              css('&').styles(backgroundColor: bgCanvas),
              css('.link-row-arrow').styles(transform: .translate(x: 2.px, y: (-2).px)),
            ]),
          ]),
        ]),
      ]),
    ]),
    css.media(
      MediaQuery.all(maxWidth: 840.px),
      [
        css('.home-container', [
          css('.spotlight-card', [
            css('&').styles(
              gridTemplate: GridTemplate(
                columns: GridTracks([GridTrack(TrackSize.fr(1))]),
              ),
            ),
            css('.spotlight-stage').styles(
              minHeight: 280.px,
              border: const Border.only(
                left: BorderSide.none(),
                top: BorderSide(color: borderSubtle, width: Unit.pixels(1)),
              ),
            ),
          ]),
          css('.craft-strip').styles(
            gridTemplate: GridTemplate(
              columns: GridTracks([GridTrack(TrackSize.fr(1))]),
            ),
          ),
        ]),
      ],
    ),
    css.media(
      MediaQuery.all(maxWidth: 640.px),
      [
        css('.home-container', [
          css('&').styles(
            padding: .only(top: 24.px, left: 16.px, right: 16.px, bottom: 56.px),
          ),
          css('.hero').styles(
            padding: .only(top: 8.px, bottom: 32.px),
          ),
          css('.spotlight-card', [
            css('&').styles(
              radius: .all(.circular(20.px)),
            ),
            css('.spotlight-content').styles(
              padding: .all(24.px),
            ),
            css('.btn-primary-pill').styles(
              width: 100.percent,
              minHeight: 48.px,
            ),
            css('.store-links', [
              css('&').styles(
                display: .grid,
                width: 100.percent,
                gridTemplate: GridTemplate(
                  columns: GridTracks([
                    GridTrack.repeat(const TrackRepeat(2), [GridTrack(TrackSize.minmax(TrackSize(Unit.zero), TrackSize.fr(1)))]),
                  ]),
                ),
              ),
              css('.btn-store-pill').styles(
                width: 100.percent,
              ),
            ]),
            css('.spotlight-stage').styles(
              padding: .only(top: 24.px, left: 20.px, right: 20.px),
            ),
          ]),
          css('.bento-row', [
            css('&').styles(
              gridTemplate: GridTemplate(
                columns: GridTracks([GridTrack(TrackSize.fr(1))]),
              ),
            ),
            css('.bento-tile').styles(
              radius: .all(.circular(16.px)),
            ),
          ]),
          css('.craft-strip').styles(
            margin: .only(top: 40.px),
          ),
        ]),
      ],
    ),
  ];
}
