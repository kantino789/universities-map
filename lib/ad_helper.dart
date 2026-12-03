import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:universities_map/config.dart';

String get _debugAndroidBannerAdUnitId =>
    'ca-app-pub-3940256099942544/6300978111';
String get _releaseAndroidBannerAdUnitId =>
    'ca-app-pub-5606607334991302/1829600643';
String get _androidBannerAdUnitId => config == Config.debug
    ? _debugAndroidBannerAdUnitId
    : _releaseAndroidBannerAdUnitId;

String get _debugIOSBannerAdUnitId => 'ca-app-pub-3940256099942544/2934735716';
// String get _releaseIOSBannerAdUnitId =>
//     'TODO';
String get _iosBannerAdUnitId => _debugIOSBannerAdUnitId;

String get bannerAdUnitId {
  if (kIsWeb) {
    return "";
  } else if (Platform.isAndroid) {
    return _androidBannerAdUnitId;
  } else if (Platform.isIOS) {
    return _iosBannerAdUnitId;
  } else {
    return "";
  }
}

/// True once consent allows ad requests and the Mobile Ads SDK is initialized.
final ValueNotifier<bool> canRequestAdsNotifier = ValueNotifier(false);

bool _mobileAdsInitialized = false;

/// Gathers user consent (UMP) and initializes the Mobile Ads SDK once
/// consent allows ad requests. Does not need to be awaited: listen to
/// [canRequestAdsNotifier] instead.
Future<void> initGoogleMobileAds() async {
  if (kIsWeb) {
    return;
  }

  final completer = Completer<void>();
  final params = ConsentRequestParameters(
    // Debug only, remove before release.
    // consentDebugSettings: ConsentDebugSettings(
    //   debugGeography: DebugGeography.debugGeographyEea,
    //   testIdentifiers: ['YOUR-HASHED-DEVICE-ID'],
    // ),
  );

  ConsentInformation.instance.requestConsentInfoUpdate(
    params,
    () async {
      await ConsentForm.loadAndShowConsentFormIfRequired((formError) async {
        if (formError != null) {
          debugPrint('${formError.errorCode}: ${formError.message}');
        }
        await _initializeMobileAdsIfAllowed();
        if (!completer.isCompleted) completer.complete();
      });
    },
    (FormError error) async {
      debugPrint('${error.errorCode}: ${error.message}');
      // The SDK falls back on the consent status of the previous session.
      await _initializeMobileAdsIfAllowed();
      if (!completer.isCompleted) completer.complete();
    },
  );

  // Consent gathered in a previous session may already allow ad requests.
  await _initializeMobileAdsIfAllowed();
  return completer.future;
}

Future<void> _initializeMobileAdsIfAllowed() async {
  if (_mobileAdsInitialized) {
    return;
  }
  if (!await ConsentInformation.instance.canRequestAds()) {
    return;
  }
  _mobileAdsInitialized = true;
  await MobileAds.instance.initialize();
  canRequestAdsNotifier.value = true;
}

Future<bool> isPrivacyOptionsRequired() async {
  if (kIsWeb) {
    return false;
  }
  return await ConsentInformation.instance
          .getPrivacyOptionsRequirementStatus() ==
      PrivacyOptionsRequirementStatus.required;
}

void showPrivacyOptionsForm() {
  ConsentForm.showPrivacyOptionsForm((formError) {
    if (formError != null) {
      debugPrint('${formError.errorCode}: ${formError.message}');
    }
  });
}
