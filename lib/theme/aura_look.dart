import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syriacosmeticsmanger/theme/aura_identity.dart';
import 'package:syriacosmeticsmanger/theme/aura_light.dart';

/// The colours of the garden at night, and of the same garden by day.
///
/// The five colours of the house never change ([forest], [ivory], [sand], [sage], [rose]); each light
/// says which of its tones stands where. What is written in [text], [secondText], [mutedText],
/// [primary], [success], [warning] or [error] is readable on [background], [surface] and [surfaceAlt]
/// of the same light; `test/signature_glass_look_test.dart` measures it.
@immutable
class AuraPalette {
  const AuraPalette._({
    required this.primary,
    required this.onPrimary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.surfaceOver,
    required this.text,
    required this.secondText,
    required this.mutedText,
    required this.border,
    required this.strongBorder,
    required this.fill,
    required this.strongFill,
    required this.leaf,
    required this.leafSoft,
    required this.success,
    required this.successMark,
    required this.successLow,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.error,
    required this.errorMark,
    required this.errorSoft,
    required this.accentBright,
    required this.before,
    required this.rest,
    required this.badge,
    required this.onBadge,
    required this.heat,
    required this.series,
  });

  static const Color forest = Color(0xFF662D91);
  static const Color ivory = Color(0xFFF9F7FB);
  static const Color sand = Color(0xFFB296C8);
  static const Color sage = Color(0xFFD4CDDA);
  static const Color rose = Color(0xFFC9B6D8);

  static const AuraPalette light = AuraPalette._(
    primary: forest,
    onPrimary: ivory,
    accent: Color(0xFF946CB3),
    background: Color(0xFFEFEAF3),
    surface: Color(0xFFFDFCFC),
    surfaceAlt: Color(0xFFECE6F1),
    surfaceOver: Color(0xFFFEFEFE),
    text: Color(0xFF321646),
    secondText: Color(0xFF55386B),
    mutedText: Color(0xFF644D75),
    border: Color(0x1C662D91),
    strongBorder: Color(0x38662D91),
    fill: Color(0x0E662D91),
    strongFill: Color(0x1A662D91),
    leaf: Color(0xFF8558A7),
    leafSoft: Color(0xFFE1D6E9),
    success: Color(0xFF19624D),
    successMark: Color(0xFF257862),
    successLow: Color(0xFF95D1C1),
    successSoft: Color(0xFFDDF1EB),
    warning: Color(0xFF764506),
    warningSoft: Color(0xFFF7E6CB),
    error: Color(0xFF8E1F3D),
    errorMark: Color(0xFFB33C5A),
    errorSoft: Color(0xFFF7E0E3),
    accentBright: Color(0xFF662D91),
    before: Color(0xFF9A7EAF),
    rest: Color(0xFF8D8097),
    badge: Color(0xFF662D91),
    onBadge: Color(0xFFFFFFFF),
    heat: <Color>[
      Color(0x0D662D91),
      Color(0xFFE7DEED),
      Color(0xFFCEBED9),
      Color(0xFFAE8FC4),
      Color(0xFF875DA7),
      Color(0xFF662D91),
    ],
    series: <Color>[
      Color(0xFF662D91),
      Color(0xFF0A8EA8),
      Color(0xFFAC8100),
      Color(0xFFB74C93),
      Color(0xFF629B5E),
      Color(0xFFB54832),
    ],
  );

  static const AuraPalette dark = AuraPalette._(
    primary: ivory,
    onPrimary: Color(0xFF321945),
    accent: Color(0xFFCEBCDC),
    background: Color(0xFF190B23),
    surface: Color(0xFF2F1840),
    surfaceAlt: Color(0xFF4C226D),
    surfaceOver: Color(0xFF331A46),
    text: ivory,
    secondText: Color(0xFFD9D2DD),
    mutedText: Color(0xFFB5ABBD),
    border: Color(0x1FDED4E5),
    strongBorder: Color(0x3DDED4E5),
    fill: Color(0x12E2D8EA),
    strongFill: Color(0x24E2D8EA),
    leaf: Color(0xFFC0A8D1),
    leafSoft: Color(0xFF662D91),
    success: Color(0xFF61DBBF),
    successMark: Color(0xFF2AC7A7),
    successLow: Color(0xFF1A664F),
    successSoft: Color(0xFF184135),
    warning: Color(0xFFEFCF9E),
    warningSoft: Color(0xFF482E5B),
    error: Color(0xFFF2AFBC),
    errorMark: Color(0xFFEE9AAA),
    errorSoft: Color(0xFF581527),
    accentBright: Color(0xFFECE4F3),
    before: Color(0xFF937BA5),
    rest: Color(0xFF897697),
    badge: Color(0xFFCEBCDC),
    onBadge: Color(0xFF321945),
    heat: <Color>[
      Color(0x0EE2D8EA),
      Color(0xFF4C226D),
      Color(0xFF662D91),
      Color(0xFF9872B5),
      Color(0xFFC8B3D7),
      Color(0xFFEDE7F1),
    ],
    series: <Color>[
      Color(0xFF946CB2),
      Color(0xFF14A0CA),
      Color(0xFFBF972F),
      Color(0xFFCF57B4),
      Color(0xFF47A575),
      Color(0xFFDB6F35),
    ],
  );

  static AuraPalette of(BuildContext context) =>
      inBrightness(Theme.of(context).brightness);

  static AuraPalette inBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  /// The words that are read best on [fill], itself laid over [surface]: [text] or [onPrimary].
  Color wordsOn(Color fill) {
    final double behind =
        Color.alphaBlend(fill, surface).computeLuminance() + .05;
    double contrast(Color words) {
      final double light = words.computeLuminance() + .05;
      return light > behind ? light / behind : behind / light;
    }

    return contrast(text) >= contrast(onPrimary) ? text : onPrimary;
  }

  /// What is filled or written in the brand's strongest colour: its own by day, ivory by night.
  final Color primary;

  /// Words and icons on [primary], [success], [warning] and [error].
  final Color onPrimary;

  /// The sand lamp as a mark: a line, a dot, an icon. For words in sand there is [warning].
  final Color accent;

  /// [accent] where it shines most: the first stop of a road, the edge of what is chosen.
  final Color accentBright;

  final Color background;
  final Color surface;

  /// A part inside a [surface]: a picture that is still loading, a track, a chip.
  final Color surfaceAlt;

  /// What floats over the page: a sheet, a menu, a question.
  final Color surfaceOver;

  final Color text;

  /// Words that belong to a figure and stand beside it.
  final Color secondText;

  /// Words nobody has to read first.
  final Color mutedText;

  final Color border;
  final Color strongBorder;

  /// A breath of colour on whatever lies behind: the ground of a segment, of a round button.
  final Color fill;
  final Color strongFill;

  /// The living colour of the shop, in which its niches are lit and its own figures are drawn. It says nothing: what went well is
  /// [success].
  final Color leaf;

  /// Behind what the shop itself says: its side of a talk, its answer to a review.
  final Color leafSoft;

  final Color success;
  final Color successMark;

  /// Where a green bar runs out to.
  final Color successLow;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color error;
  final Color errorMark;
  final Color errorSoft;

  /// The same measure in the period before, and everything that is neither chosen nor before.
  final Color before;
  final Color rest;

  final Color badge;
  final Color onBadge;

  /// Six steps of light, from an hour without an order to the fullest one.
  final List<Color> heat;

  /// The colours of several lines in one chart, always in this order.
  final List<Color> series;
}

/// The corners of the look.
abstract final class AuraShape {
  /// The pane that leads a page, and a sheet.
  static const double stage = 28;
  static const double card = 24;
  static const double inner = 16;

  /// A photograph.
  static const double photo = 16;
  static const double input = 16;
  static const double glass = 28;
  static const double button = 999;

  /// The least height of anything that is touched.
  static const double touch = 48;

  /// A pane through which nothing shines, for a decoration that cannot be a `AuraPaneWidget`.
  static BoxDecoration paper(BuildContext context, {double corner = card}) =>
      BoxDecoration(
          gradient: AuraLight.of(context).paperGradient,
          borderRadius: BorderRadius.circular(corner),
          border: Border.all(color: AuraPalette.of(context).border));

  /// A bar at the foot or the head of a page: paper from edge to edge, with one hairline to the page.
  static BoxDecoration bar(BuildContext context, {bool isAtFoot = true}) {
    final AuraPalette palette = AuraPalette.of(context);
    final BorderSide line = BorderSide(color: palette.border);
    return BoxDecoration(
        color: palette.surface,
        border: isAtFoot ? Border(top: line) : Border(bottom: line));
  }

  /// The line around a field.
  static OutlineInputBorder field(Color color, [double width = 1]) =>
      OutlineInputBorder(
          borderRadius: BorderRadius.circular(input),
          borderSide: BorderSide(color: color, width: width));
}

/// The letters of the shop: one family for a page in Arabic, one for a page in English, and thin
/// [figures] for a number that stands alone, in both.
///
/// The shared text styles are read without a context, so the language is told here by the app itself
/// before it builds a page.
abstract final class AuraType {
  static const String arabic = AuraIdentity.arabicLetters;
  static const String latin = AuraIdentity.latinLetters;

  /// The letters of an English page again, as one file that draws every weight between 200 and 700 and
  /// gives every digit the same width. It has digits, signs and Latin letters only.
  static const String figures = 'AuraFigures';

  /// The letters of an English page have no Arabic ones; a name written in Arabic inside it takes them
  /// from the family of an Arabic page.
  static const List<String> fallback = <String>[arabic];

  static String _languageCode = 'ar';

  static String get languageCode => _languageCode;

  static String get family => _languageCode == 'ar' ? arabic : latin;

  /// Dates are written in the same digits as prices and counts, in every language.
  static void readIn(String languageCode) {
    _languageCode = languageCode;
    DateFormat.useNativeDigitsByDefaultFor('ar', false);
  }

  /// A number that stands alone. The larger it is the thinner and the closer it is set.
  static TextStyle figure(double size, {double? weight, Color? color}) {
    final double drawn =
        weight ?? (size >= 44 ? 250 : (size >= 24 ? 300 : 400));

    return TextStyle(
      fontFamily: figures,
      fontFamilyFallback: const <String>[latin, arabic],
      fontSize: size,
      height: 1.05,
      color: color,
      letterSpacing: size >= 24 ? -size * .035 : 0,
      fontWeight: FontWeight.values[(drawn / 100).round().clamp(1, 9) - 1],
      fontVariations: <FontVariation>[FontVariation.weight(drawn)],
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
  }

  /// A price that no longer counts. In the letters of the figures, since the line through a word is as
  /// thin as a hair in the Arabic ones and nobody sees it.
  static TextStyle struck(double size, Color color) =>
      figure(size, weight: 500, color: color).copyWith(
          height: 1.4,
          decoration: TextDecoration.lineThrough,
          decorationColor: color);

  /// Words in the letters of the language being read, never set apart or drawn together.
  static TextStyle words(double size, FontWeight weight, [Color? color]) =>
      TextStyle(
        fontFamily: family,
        fontFamilyFallback: fallback,
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: 0,
      );

  /// The name of a page.
  static TextStyle get pageTitle => words(27, FontWeight.w800);

  /// The name of a part of a page, and of a sheet.
  static TextStyle get title => words(17, FontWeight.w800);

  /// The name of a figure, a row, a button.
  static TextStyle get label => words(14, FontWeight.w700);

  /// What is said about it. Nothing that is read is written smaller.
  static TextStyle get note => words(14, FontWeight.w500);

  /// The smallest words there are, for a name under a mark.
  static TextStyle get small => words(13, FontWeight.w700);

  /// The name of a field on the edge of it. Flutter draws it at three quarters, so this is [small] once it is there.
  static TextStyle get nameOnTheEdge => words(17.4, FontWeight.w600);

  /// A number on the axis of a chart, the smallest there is.
  static TextStyle get axis => figure(12, weight: 500);
}
