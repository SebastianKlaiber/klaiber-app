// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:klaiber_app/components/site_footer.dart' as _site_footer;
import 'package:klaiber_app/components/site_header.dart' as _site_header;
import 'package:klaiber_app/constants/theme.dart' as _theme;
import 'package:klaiber_app/pages/home.dart' as _home;
import 'package:klaiber_app/pages/privacy.dart' as _privacy;
import 'package:klaiber_app/app.dart' as _app;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  styles: () => [
    ..._theme.globalStyles,
    ..._app.App.styles,
    ..._site_footer.SiteFooter.styles,
    ..._site_header.SiteHeader.styles,
    ..._home.HomePage.styles,
    ..._privacy.PrivacyPage.styles,
  ],
);
