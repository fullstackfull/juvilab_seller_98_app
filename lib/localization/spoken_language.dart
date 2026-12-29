import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syriacosmeticsmanger/localization/models/language_model.dart';
import 'package:syriacosmeticsmanger/utill/app_constants.dart';

/// The language of the app before anybody has chosen one, and the one the seller has chosen since.
abstract final class SpokenLanguage {
  /// What the seller chose. Without a choice the language of the telephone where the shop speaks it, and else the first of the shop.
  static LanguageModel of(SharedPreferences? preferences) =>
      _known(preferences?.getString(AppConstants.languageCode)) ??
      _known(_phone.languageCode) ??
      AppConstants.languages.first;

  /// What the telephone spoke when the app was opened, so that the words on the screen and those asked of the shop stay in one language.
  static Locale? _spokenByThePhone;
  static Locale get _phone =>
      _spokenByThePhone ??= PlatformDispatcher.instance.locale;

  @visibleForTesting
  static void thePhoneSpeaks(Locale? locale) => _spokenByThePhone = locale;

  static LanguageModel? _known(String? code) => AppConstants.languages
      .where((language) => language.languageCode == code)
      .firstOrNull;
}

/// A clock of twenty-four hours is what is read in France and in Italy.
bool readsTwentyFourHours(String? languageCode) =>
    languageCode == 'fr' || languageCode == 'it';
