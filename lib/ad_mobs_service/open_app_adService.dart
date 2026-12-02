import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:photo_frame_second/ad_mobs_service/ad_mob_service.dart';
import 'package:photo_frame_second/views/home_page.dart';

class AppOpenAdManager {
  BuildContext context;

  AppOpenAdManager(this.context);

  /// Maximum duration allowed between loading and showing the ad.
  final Duration maxCacheDuration = const Duration(hours: 4);

  /// Keep track of load time so we don't show an expired ad.
  DateTime? _appOpenLoadTime;

  // Test/live switch AdMobService.useTestAds se hota hai
  static String get openAppAdUnitId => AdMobService.openAppAdUnitId;

  AppOpenAd? _appOpenAd;
  bool _isShowingAd = false;

  /// Load an AppOpenAd.
  AppOpenAd? loadAd() {
    AppOpenAd.load(
      adUnitId: openAppAdUnitId,
      request: AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(onAdLoaded: (ad) {
        //  _appOpenLoadTime = DateTime.now();
        _appOpenAd = ad;
        _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
          // onAdShowedFullScreenContent: (ad) {
          //   _isShowingAd = true;
          //   print("$ad onAdShowedFullScreenContent");
          // },
          onAdFailedToShowFullScreenContent: (ad, error) {
            _isShowingAd = false;
            ad.dispose();
            _appOpenAd = null;
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => HomePage()));
          },
          onAdDismissedFullScreenContent: (ad) async {
            _isShowingAd = false;
            ad.dispose();
            _appOpenAd = null;
            // await Future.delayed(Duration(milliseconds: 1500));
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => HomePage()));

            // loadAd();
          },
        );
        _appOpenAd!.show();
        _appOpenAd = null;
      }, onAdFailedToLoad: (error) async {
        await Future.delayed(Duration(milliseconds: 1000));

        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => HomePage()));
      }),
    );
    return _appOpenAd;

    // We will implement this below.
  }

  /// Whether an ad is available to be shown.
  bool get isAdAvailable {
    return _appOpenAd != null;
  }

  void showAdIfAvailable() {
    if (!isAdAvailable) {
      loadAd();
      return;
    }
    if (_isShowingAd) {
      return;
    }
    // if (DateTime.now().subtract(maxCacheDuration).isAfter(_appOpenLoadTime!)) {
    //   print('Maximum cache duration exceeded. Loading another ad.');
    //   _appOpenAd!.dispose();
    //   _appOpenAd = null;
    //   loadAd();
    //   return;
    // }
    // Set the fullScreenContentCallback and show the ad.
  }
}

/// Listens for app foreground events and shows app open ads.
class AppLifecycleReactor {
  final AppOpenAdManager appOpenAdManager;

  AppLifecycleReactor({required this.appOpenAdManager});

  void listenToAppStateChanges() {
    AppStateEventNotifier.startListening();
    AppStateEventNotifier.appStateStream
        .forEach((state) => _onAppStateChanged(state));
  }

  void _onAppStateChanged(AppState appState) {
    // Try to show an app open ad if the app is being resumed and
    // we're not already showing an app open ad.
    if (appState == AppState.foreground) {
      appOpenAdManager.showAdIfAvailable();
    }
  }
}
