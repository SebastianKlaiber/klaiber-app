import 'package:jaspr/dom.dart';

const bgCanvas = Color('#FAFBF9');
const bgSurface = Color('#FFFFFF');
const bgSurfaceMuted = Color('#F3F5F1');
const bgAccentWash = Color('#F1F7EC');

const borderSubtle = Color('#E6EAE2');
const borderHover = Color('#CFD8C8');

const textPrimary = Color('#141A13');
const textSecondary = Color('#525C50');
const textMuted = Color('#7A8478');

const accentPrimary = Color('#3F7D24');
const accentPrimaryHover = Color('#32661B');
const accentBrand = Color('#549635');
const accentSprout = Color('#A6D663');
const accentTintBg = Color('#E8F4DC');
const accentTintText = Color('#2B5A17');

const fontSans = FontFamily.list([
  FontFamily('Plus Jakarta Sans'),
  FontFamily('-apple-system'),
  FontFamily('BlinkMacSystemFont'),
  FontFamily('Segoe UI'),
  FontFamilies.sansSerif,
]);

const fontMono = FontFamily.list([
  FontFamily('JetBrains Mono'),
  FontFamily('ui-monospace'),
  FontFamily('SFMono-Regular'),
  FontFamilies.monospace,
]);

@css
List<StyleRule> get globalStyles => [
  css.import('https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;500&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap'),
  css('*, *::before, *::after').styles(
    boxSizing: .borderBox,
  ),
  css('html, body').styles(
    width: 100.percent,
    minHeight: 100.vh,
    padding: .zero,
    margin: .zero,
    color: textPrimary,
    fontFamily: fontSans,
    backgroundColor: bgCanvas,
    raw: {
      '-webkit-font-smoothing': 'antialiased',
      '-moz-osx-font-smoothing': 'grayscale',
    },
  ),
  css('a').styles(
    color: accentPrimary,
    textDecoration: const TextDecoration(line: .none),
  ),
  css('a:focus-visible, button:focus-visible').styles(
    radius: .all(.circular(6.px)),
    outline: const Outline(color: accentBrand, style: .solid, width: OutlineWidth(Unit.pixels(2))),
    raw: {'outline-offset': '3px'},
  ),
  css('img').styles(
    display: .block,
    maxWidth: 100.percent,
  ),
  css.media(
    const MediaQuery.raw('(prefers-reduced-motion: reduce)'),
    [
      css('*').styles(
        raw: {
          'animation': 'none !important',
          'transition': 'none !important',
        },
      ),
    ],
  ),
];
