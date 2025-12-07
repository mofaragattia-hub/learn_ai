import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:learn_ai/l10n/app_localizations.dart';
import '../../logic/providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navSettings),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text(l10n.settingsLanguage),
            subtitle: Text(locale.languageCode == 'en' ? 'English' : 'العربية'),
            leading: const Icon(Icons.language),
            onTap: () {
              ref.read(localeProvider.notifier).toggleLocale();
            },
            trailing: const Icon(Icons.swap_horiz),
          ),
          const Divider(),
          // Placeholder for theme toggle, handled by ThemeMode.system currently or setup a ThemeProvider
          ListTile(
            title: Text(l10n.settingsTheme),
            subtitle: const Text("System Default"),
            leading: const Icon(Icons.brightness_6),
            onTap: () {
              // Toggle theme logic
            },
          ),
          const Divider(),
          ListTile(
            title: Text(l10n.settingsAbout),
            subtitle: const Text("Version 1.0.0"),
            leading: const Icon(Icons.info_outline),
          ),
        ],
      ),
    );
  }
}
