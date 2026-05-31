class LanguageModel {
  final String code;
  final String name;
  final String flag;

  const LanguageModel({
    required this.code,
    required this.name,
    required this.flag,
  });

  static const languages = [
    LanguageModel(
      code: 'uk',
      name: 'Українська',
      flag: '🇺🇦',
    ),
    LanguageModel(
      code: 'en',
      name: 'English',
      flag: '🇬🇧',
    ),
    LanguageModel(
      code: 'pl',
      name: 'Polski',
      flag: '🇵🇱',
    ),
    LanguageModel(
      code: 'th',
      name: 'ไทย',
      flag: '🇹🇭',
    ),
    LanguageModel(
      code: 'nl',
      name: 'Nederlands',
      flag: '🇳🇱',
    ),
  ];
}