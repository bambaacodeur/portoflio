import 'package:web/web.dart' as web;

/// Keeps `<html lang>` in step with the chosen language, so screen readers
/// pronounce the page correctly and browsers stop offering to translate it.
void setDocumentLanguage(String code) =>
    web.document.documentElement?.setAttribute('lang', code);
