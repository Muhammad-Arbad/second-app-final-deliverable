import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdMobService {
  // true  = Google TEST ads har build me (client testing APK)
  // false = LIVE ads release build me - Play Store se pehle false karo!
  // Debug build (flutter run) me hamesha test ads aate hain.
  static const bool useTestAds = true;

  static bool get _test => kDebugMode || useTestAds;

  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return _test
          ? 'ca-app-pub-3940256099942544/6300978111' // Google test banner
          : 'ca-app-pub-3398262524144530/8836364496';
    } else if (Platform.isIOS) {
      return '<YOUR_IOS_BANNER_AD_UNIT_ID>';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get openAppAdUnitId {
    if (Platform.isAndroid) {
      return _test
          ? 'ca-app-pub-3940256099942544/9257395921' // Google test app open
          : 'ca-app-pub-3398262524144530/6358812600';
    } else if (Platform.isIOS) {
      return '<YOUR_IOS_APP_OPEN_AD_UNIT_ID>';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get interstitialAdUnitId {
    if (Platform.isAndroid) {
      return _test
          ? 'ca-app-pub-3940256099942544/1033173712' // Google test interstitial
          : 'ca-app-pub-2704682814304081/2235292196'; // Original id from client in first app
    } else if (Platform.isIOS) {
      return '<YOUR_IOS_INTERSTITIAL_AD_UNIT_ID>';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get rewardedAdUnitId {
    if (Platform.isAndroid) {
      return _test
          ? 'ca-app-pub-3940256099942544/5224354917' // Google test rewarded
          : 'ca-app-pub-3398262524144530/1890278469';
    } else if (Platform.isIOS) {
      return '<YOUR_IOS_REWARDED_AD_UNIT_ID>';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String get rewardedInterstitialAdId {
    return _test
        ? 'ca-app-pub-3940256099942544/5354046379' // Google test rewarded interstitial
        : 'ca-app-pub-3398262524144530/3924220953';
  }

  static String get nativeAdUnitId {
    if (Platform.isAndroid) {
      return _test
          ? 'ca-app-pub-3940256099942544/2247696110' // Google test native
          : 'ca-app-pub-3398262524144530/1535055249';
    } else if (Platform.isIOS) {
      return '<YOUR_IOS_NATIVE_AD_UNIT_ID>';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static final BannerAdListener bannerAdListener = BannerAdListener(
    onAdLoaded: (ad) {},
    onAdFailedToLoad: (ad, errorCode) {
      ad.dispose();
    },
    onAdOpened: ((ad) {}),
  );
}
