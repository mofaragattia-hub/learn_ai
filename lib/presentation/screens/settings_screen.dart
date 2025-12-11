import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:learn_ai/l10n/app_localizations.dart';
import 'package:learn_ai/logic/ad_manager.dart';
import '../../logic/providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _bannerAd = AdManager.instance.createBannerAd(
      onAdLoaded: (ad) {
        if (mounted) {
          setState(() {
            _isAdLoaded = true;
          });
        }
      },
      onAdFailedToLoad: (ad, error) {
        debugPrint('BannerAd failed to load: $error');
        // Ad is already disposed by the manager's listener
        if (mounted) {
          setState(() {
            _isAdLoaded = false;
            _bannerAd = null;
          });
        }
      },
    );
    _bannerAd?.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  title: Text(l10n.settingsLanguage),
                  subtitle:
                      Text(locale.languageCode == 'en' ? 'English' : 'العربية'),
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
          ),
          if (_isAdLoaded && _bannerAd != null)
            SafeArea(
              top: false,
              child: Container(
                alignment: Alignment.center,
                width: _bannerAd!.size.width.toDouble(),
                height: _bannerAd!.size.height.toDouble(),
                child: AdWidget(ad: _bannerAd!),
              ),
            ),
        ],
      ),
    );
  }
}
