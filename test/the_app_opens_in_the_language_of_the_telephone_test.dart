import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syriacosmeticsmanger/data/datasource/remote/dio/dio_client.dart';
import 'package:syriacosmeticsmanger/data/datasource/remote/dio/logging_interceptor.dart';
import 'package:syriacosmeticsmanger/localization/controllers/localization_controller.dart';
import 'package:syriacosmeticsmanger/localization/spoken_language.dart';
import 'package:syriacosmeticsmanger/utill/app_constants.dart';

/// The app speaks the language of the telephone where the shop has it and French where it does not, until somebody chooses; and the shop is
/// asked for its answers in the same language.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(() => SpokenLanguage.thePhoneSpeaks(null));

  Future<SharedPreferences> chosen(String? language, {String? country}) {
    SharedPreferences.setMockInitialValues(<String, Object>{
      if (language != null) AppConstants.languageCode: language,
      if (country != null) AppConstants.countryCode: country,
    });
    return SharedPreferences.getInstance();
  }

  for (final (String phone, String spoken) in const <(String, String)>[
    ('fr', 'fr'),
    ('it', 'it'),
    ('en', 'en'),
    ('ar', 'ar'),
    ('de', 'fr'),
    ('es', 'fr'),
  ]) {
    test('a telephone in $phone opens the app in $spoken', () async {
      SpokenLanguage.thePhoneSpeaks(Locale(phone));
      final SharedPreferences preferences = await chosen(null);
      final LocalizationController controller =
          LocalizationController(sharedPreferences: preferences);

      expect(controller.locale.languageCode, spoken);
      expect(AppConstants.languages[controller.languageIndex!].languageCode,
          spoken);
      expect(controller.getCurrentLanguage(), spoken);
      expect(
          DioClient('https://shop.test', null,
                  loggingInterceptor: LoggingInterceptor(),
                  sharedPreferences: preferences)
              .dio!
              .options
              .headers[AppConstants.langKey],
          spoken);
      // What the telephone speaks is not a choice of the reader.
      expect(preferences.getString(AppConstants.languageCode), isNull);
    });
  }

  test('whoever chose a language keeps it', () async {
    SpokenLanguage.thePhoneSpeaks(const Locale('it'));
    final SharedPreferences preferences = await chosen('ar', country: 'SY');

    expect(LocalizationController(sharedPreferences: preferences).locale,
        const Locale('ar', 'SY'));
    expect(
        DioClient('https://shop.test', null,
                loggingInterceptor: LoggingInterceptor(),
                sharedPreferences: preferences)
            .dio!
            .options
            .headers[AppConstants.langKey],
        'ar');
  });

  test(
      'a language the shop no longer has gives way to the one of the telephone',
      () async {
    SpokenLanguage.thePhoneSpeaks(const Locale('it'));
    final SharedPreferences preferences = await chosen('bn', country: 'BD');

    expect(LocalizationController(sharedPreferences: preferences).locale,
        const Locale('it', 'IT'));
  });
}
