// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Mijn Winkel';

  @override
  String get productsTab => 'Producten';

  @override
  String get settingsTab => 'Instellingen';

  @override
  String get language => 'Taal';

  @override
  String get selectLanguage => 'Selecteer taal';

  @override
  String get products => 'Producten';

  @override
  String get total => 'Totaal';

  @override
  String get sum => 'Som';

  @override
  String addedDate(String date) {
    return 'Added: $date';
  }

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get shirt => 'T-shirt';

  @override
  String get shoes => 'Schoenen';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get availableLanguages => 'Beschikbare talen';

  @override
  String get languageChanged => 'Language changed';

  @override
  String get welcome => 'Welcome';

  @override
  String get loading => 'Loading...';
}
