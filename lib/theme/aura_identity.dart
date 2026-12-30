// Written by scripts/brand/apply.php from brand/brand.json. Do not edit.
import 'dart:ui' show Color;

/// A drawing of the brand: its file, how wide it is to its height, and how wide it stands at
/// the least by the guide of the brand.
typedef BrandDrawing = ({String file, double shape, double least});

/// Who this shop is: its name, its letters, its logo and the ground it opens on.
abstract final class AuraIdentity {
  static const String nameInArabic = 'جوفيلاب';
  static const String nameInEnglish = 'JuveLab';

  /// The name on a page in [languageCode].
  static String nameIn(String? languageCode) =>
      languageCode == 'ar' ? nameInArabic : nameInEnglish;

  /// The letters of a page in Arabic and of one in English, as pubspec.yaml calls them, and
  /// the words a theme of the server knows them by.
  static const String arabicLetters = 'IBM Plex Sans Arabic';
  static const String latinLetters = 'IBM Plex Sans';
  static const String arabicLettersId = 'ibm_plex_sans_arabic';
  static const String latinLettersId = 'ibm_plex_sans';

  /// The whole logo and the small sign, for a pale ground and for a dark one.
  static const BrandDrawing logoOnLight = (
    file: 'assets/svg/aura-logo-on-light.svg',
    shape: 3.556,
    least: 96,
  );
  static const BrandDrawing logoOnDark = (
    file: 'assets/svg/aura-logo-on-dark.svg',
    shape: 3.556,
    least: 96,
  );
  static const BrandDrawing signOnLight = (
    file: 'assets/svg/aura-monogram-on-light.svg',
    shape: 5.172,
    least: 0,
  );
  static const BrandDrawing signOnDark = (
    file: 'assets/svg/aura-monogram-on-dark.svg',
    shape: 5.172,
    least: 0,
  );

  /// The name in words, where not even the sign has the room it asks for.
  static const Color inkOnLight = Color(0xFF210E2E);
  static const Color inkOnDark = Color(0xFFF7F4FA);

  /// The ground the app opens on, the same on the launch screens of Android and iOS, and
  /// whether the logo for a dark ground stands on it.
  static const Color launchGround = Color(0xFFFFFFFF);
  static const bool isLaunchDark = false;
}
