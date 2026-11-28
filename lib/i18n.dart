import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'html_lang_stub.dart' if (dart.library.js_interop) 'html_lang_web.dart';

/// The two languages the portfolio is written in.
enum Lang {
  en,
  fr;

  Locale get locale => Locale(name);
}

/// The viewer's language. Starts from the browser language (French
/// browsers get French, everyone else English) and, once the viewer picks
/// one, remembers it on this browser.
final ValueNotifier<Lang> appLang = ValueNotifier(Lang.en);

const _langKey = 'lang';

Future<void> loadLang() async {
  final device =
      PlatformDispatcher.instance.locales.any((l) => l.languageCode == 'fr');
  appLang.value = device ? Lang.fr : Lang.en;
  try {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_langKey);
    if (saved != null) appLang.value = Lang.values.byName(saved);
  } catch (_) {
    // Storage blocked or unknown value: keep the browser language.
  }
  setDocumentLanguage(appLang.value.name);
}

Future<void> toggleLang() async {
  final next = appLang.value == Lang.fr ? Lang.en : Lang.fr;
  appLang.value = next;
  setDocumentLanguage(next.name);
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, next.name);
  } catch (_) {}
}

extension LangContext on BuildContext {
  /// Current language. Reading it makes the widget rebuild on a switch.
  Lang get lang =>
      Localizations.localeOf(this).languageCode == 'fr' ? Lang.fr : Lang.en;

  bool get isFr => lang == Lang.fr;

  /// Picks the English or French version of a UI string.
  String tr(String en, String fr) => isFr ? fr : en;
}
