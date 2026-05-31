import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('uk');

  Locale get locale => _locale;

  LocaleProvider() {
    loadLocale();
  }

  Future<void> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();

    final code =
        prefs.getString('language_code') ?? 'uk';

    _locale = Locale(code);

    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;

    notifyListeners();

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      'language_code',
      locale.languageCode,
    );
  }
}