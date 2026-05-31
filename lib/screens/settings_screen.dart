import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/language_model.dart';
import '../providers/locale_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n =
    AppLocalizations.of(context)!;

    final provider =
    Provider.of<LocaleProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.settingsTab,
        ),
      ),

      body: ListView(
        children: [
          ListTile(
            leading: const Icon(
              Icons.language,
            ),

            title: Text(
              l10n.language,
            ),

            subtitle: Text(
              l10n.selectLanguage,
            ),
          ),

          const Divider(),

          ...LanguageModel.languages.map(
                (language) =>
                RadioListTile<String>(
                  value: language.code,

                  groupValue: provider
                      .locale.languageCode,

                  onChanged: (value) async {
                    if (value == null)
                      return;

                    await provider
                        .setLocale(
                      Locale(value),
                    );

                    if (context.mounted) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(
                        SnackBar(
                          content: Text(
                            l10n.languageChanged,
                          ),
                        ),
                      );
                    }
                  },

                  title: Row(
                    children: [
                      Text(
                        language.flag,
                        style:
                        const TextStyle(
                          fontSize: 24,
                        ),
                      ),

                      const SizedBox(
                        width: 12,
                      ),

                      Text(
                        language.name,
                      ),
                    ],
                  ),
                ),
          ),
        ],
      ),
    );
  }
}