// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Мій Магазин';

  @override
  String get productsTab => 'Товари';

  @override
  String get settingsTab => 'Налаштування';

  @override
  String get language => 'Мова';

  @override
  String get selectLanguage => 'Оберіть мову';

  @override
  String get products => 'Товари';

  @override
  String get total => 'Всього';

  @override
  String get sum => 'Сума';

  @override
  String addedDate(String date) {
    return 'Додано: $date';
  }

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count товарів',
      few: '$count товари',
      one: '1 товар',
      zero: 'Немає товарів',
    );
    return '$_temp0';
  }

  @override
  String get shirt => 'Футболка';

  @override
  String get shoes => 'Кросівки';

  @override
  String get save => 'Зберегти';

  @override
  String get cancel => 'Скасувати';

  @override
  String get delete => 'Видалити';

  @override
  String get edit => 'Редагувати';

  @override
  String get add => 'Додати';

  @override
  String get availableLanguages => 'Доступні мови';

  @override
  String get languageChanged => 'Мову змінено';

  @override
  String get welcome => 'Ласкаво просимо';

  @override
  String get loading => 'Завантаження...';
}
