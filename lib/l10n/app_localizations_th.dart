// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'ร้านค้าของฉัน';

  @override
  String get productsTab => 'สินค้า';

  @override
  String get settingsTab => 'การตั้งค่า';

  @override
  String get language => 'ภาษา';

  @override
  String get selectLanguage => 'เลือกภาษา';

  @override
  String get products => 'สินค้า';

  @override
  String get total => 'ทั้งหมด';

  @override
  String get sum => 'ยอดรวม';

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
  String get shirt => 'เสื้อยืด';

  @override
  String get shoes => 'รองเท้า';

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
  String get availableLanguages => 'ภาษาที่ใช้ได้';

  @override
  String get languageChanged => 'Language changed';

  @override
  String get welcome => 'Welcome';

  @override
  String get loading => 'Loading...';
}
