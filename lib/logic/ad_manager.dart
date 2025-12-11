import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdManager {
  static final AdManager instance = AdManager._internal();

  factory AdManager() {
    return instance;
  }

  AdManager._internal();

  Future<void> initialize() async {
    await MobileAds.instance.initialize();
  }

  // Helper to get the correct ad unit ID based on platform
  // THESE ARE TEST IDS. Replace with your own.
  String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-9254331228151287/2628081619';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3940256099942544/2934735716';
    }
    throw UnsupportedError('Unsupported platform');
  }

  String get interstitialAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-9254331228151287/7630509741';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3940256099942544/4411468910';
    }
    throw UnsupportedError('Unsupported platform');
  }

  String get rewardedAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-9254331228151287/8672962828';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3940256099942544/1712485313';
    }
    throw UnsupportedError('Unsupported platform');
  }

  // --- Banner Ads ---
  // Managed instance (optional, for simple use cases)
  BannerAd? _bannerAd;
  bool _isBannerAdLoaded = false;

  // Factory method to create a new BannerAd
  BannerAd createBannerAd({
    required Function(Ad) onAdLoaded,
    required Function(Ad, LoadAdError) onAdFailedToLoad,
  }) {
    return BannerAd(
      adUnitId: bannerAdUnitId, // Uses the existing getter
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: onAdLoaded,
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          onAdFailedToLoad(ad, error);
        },
      ),
    );
  }

  // Legacy/Singleton support
  void loadBannerAd({
    required Function(Ad) onAdLoaded,
    required Function(Ad, LoadAdError) onAdFailedToLoad,
  }) {
    _bannerAd?.dispose(); // Dispose previous if any
    _bannerAd = createBannerAd(
      onAdLoaded: (ad) {
        _isBannerAdLoaded = true;
        onAdLoaded(ad);
      },
      onAdFailedToLoad: (ad, error) {
        _isBannerAdLoaded = false;
        // ad is already disposed in createBannerAd listener
        onAdFailedToLoad(ad, error);
      },
    );
    _bannerAd!.load();
  }

  // Helper to build the widget from an ad instance
  Widget getAdWidget(BannerAd? ad, {bool isLoaded = true}) {
    if (isLoaded && ad != null) {
      return SizedBox(
        width: ad.size.width.toDouble(),
        height: ad.size.height.toDouble(),
        child: AdWidget(ad: ad),
      );
    }
    return const SizedBox.shrink();
  }

  // Legacy getter using the singleton instance
  Widget getBannerAdWidget() {
    return getAdWidget(_bannerAd, isLoaded: _isBannerAdLoaded);
  }

  void disposeBannerAd() {
    _bannerAd?.dispose();
    _bannerAd = null;
    _isBannerAdLoaded = false;
  }

  // --- Interstitial Ads ---
  InterstitialAd? _interstitialAd;

  void loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _interstitialAd!.fullScreenContentCallback =
              FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              loadInterstitialAd(); // Reload for next time
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              loadInterstitialAd(); // Reload for next time
            },
          );
        },
        onAdFailedToLoad: (error) {
          debugPrint('InterstitialAd failed to load: $error');
        },
      ),
    );
  }

  void showInterstitialAd() {
    if (_interstitialAd != null) {
      _interstitialAd!.show();
      _interstitialAd = null; // It will be reloaded in the callback
    } else {
      debugPrint('InterstitialAd not ready yet.');
      loadInterstitialAd(); // Try loading again
    }
  }

  // --- Rewarded Ads ---
  RewardedAd? _rewardedAd;

  void loadRewardedAd() {
    RewardedAd.load(
      adUnitId: rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              loadRewardedAd(); // Reload for next time
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              loadRewardedAd(); // Reload for next time
            },
          );
        },
        onAdFailedToLoad: (error) {
          debugPrint('RewardedAd failed to load: $error');
        },
      ),
    );
  }

  void showRewardedAd({required Function(RewardItem) onUserEarnedReward}) {
    if (_rewardedAd != null) {
      _rewardedAd!.show(onUserEarnedReward: (ad, reward) {
        onUserEarnedReward(reward);
      });
      _rewardedAd = null; // It will be reloaded in the callback
    } else {
      debugPrint('RewardedAd not ready yet.');
      loadRewardedAd(); // Try loading again
    }
  }
}
