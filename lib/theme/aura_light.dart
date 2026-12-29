import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The light of the garden: what is a gradient, a glow or an edge and never a word.
///
/// [AuraPalette] holds the plain colours. The two lights hold the same parts, so that a widget asks
/// for the part and never for the hour.
@immutable
class AuraLight {
  const AuraLight._({
    required this.ground,
    required this.fieldAbove,
    required this.fieldBelow,
    required this.pane,
    required this.paper,
    required this.paneShadow,
    required this.paneLamp,
    required this.edgeLamp,
    required this.edgeAbove,
    required this.edgeBelow,
    required this.stage,
    required this.stageAbove,
    required this.stageBelow,
    required this.flash,
    required this.lamp,
    required this.onLamp,
    required this.lampEdge,
    required this.lampShadow,
    required this.sheet,
    required this.glass,
    required this.glassEdge,
    required this.veil,
    required this.bar,
    required this.chosenBar,
    required this.liquid,
    required this.goal,
  });

  static const AuraLight night = AuraLight._(
    ground: <Color>[Color(0xFF190B1E), Color(0xFF170A1D), Color(0xFF24102B)],
    fieldAbove: Color(0x1CD9BBF2),
    fieldBelow: Color(0x389E74BE),
    pane: <Color>[Color(0x5C653B88), Color(0x753E1E47), Color(0x8F33143E)],
    paper: <Color>[Color(0xFF371C40), Color(0xFF2A1432), Color(0xFF25112D)],
    paneShadow: <BoxShadow>[],
    paneLamp: Color(0x0DE4C7FE),
    edgeLamp: Color(0xB3F0DFFE),
    edgeAbove: Color(0x2BE2D3EF),
    edgeBelow: Color(0x0DE2D3EF),
    stage: <Color>[Color(0x5C653B88), Color(0x753E1E47), Color(0x8F33143E)],
    stageAbove: Color(0x0FE4C7FE),
    stageBelow: Color(0x00000000),
    flash: Color(0x2BECD8FE),
    lamp: sandLamp,
    onLamp: onSandLamp,
    lampEdge: Color(0x80F2E9FC),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x73D9BBF2),
          blurRadius: 54,
          spreadRadius: -16,
          offset: Offset(0, 14)),
    ],
    sheet: <Color>[Color(0xFF552C6A), Color(0xFF482454)],
    glass: Color(0x9E41214B),
    glassEdge: Color(0x33F2E5F9),
    veil: Color(0x9E0D0410),
    bar: <Color>[Color(0xFFD19CF7), Color(0xFF76469C)],
    chosenBar: <Color>[Color(0xFFF3EAFB), Color(0xFFDABBF3), Color(0xFFC388D9)],
    liquid: <Color>[Color(0xFFF7E3FD), Color(0xFFD19CF7), Color(0xFF693791)],
    goal: <Color>[Color(0xFF7F52A3), Color(0xFFD19CF7)],
  );

  static const AuraLight day = AuraLight._(
    ground: <Color>[Color(0xFFF7F4FC), Color(0xFFEDE7F4), Color(0xFFE8E0F0)],
    fieldAbove: Color(0xB3F3E9FA),
    fieldBelow: Color(0xB8D0C0E1),
    pane: <Color>[Color(0xF0FFFFFF), Color(0xD1F9F3FA), Color(0xC7F7F5FB)],
    paper: <Color>[Color(0xFFFEFEFE), Color(0xFFF9F3FB), Color(0xFFF8F3FC)],
    paneShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x40562970),
          blurRadius: 36,
          spreadRadius: -26,
          offset: Offset(0, 26)),
      BoxShadow(color: Color(0x0D56296F), blurRadius: 1, offset: Offset(0, 1)),
    ],
    paneLamp: Color(0x33F3E9F8),
    edgeLamp: Color(0xFFFFFFFF),
    edgeAbove: Color(0xF2FFFFFF),
    edgeBelow: Color(0x1A56296F),
    stage: <Color>[Color(0xFF492355), Color(0xFF351340), Color(0xFF34143F)],
    stageAbove: Color(0x1FE4C7FE),
    stageBelow: Color(0x579E74BE),
    flash: Color(0x57E3C0FE),
    lamp: <Color>[Color(0xFF7D4CA7), Color(0xFF672D92), Color(0xFF662D91)],
    onLamp: Color(0xFFF7F8FA),
    lampEdge: Color(0x29FFFFFF),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x99662D91),
          blurRadius: 40,
          spreadRadius: -18,
          offset: Offset(0, 26)),
    ],
    sheet: <Color>[Color(0xFFFFFFFF), Color(0xFFFDFCFE)],
    glass: Color(0xA8FFFFFF),
    glassEdge: Color(0xE6FFFFFF),
    veil: Color(0x613D1C48),
    bar: <Color>[Color(0xFF9B73B8), Color(0xFFD3BDE4)],
    chosenBar: <Color>[Color(0xFFA25BBA), Color(0xFFC579E1), Color(0xFFDA93FC)],
    liquid: <Color>[Color(0xFF966BB8), Color(0xFF8657AB), Color(0xFF612C82)],
    goal: <Color>[Color(0xFF6C3796), Color(0xFF9B73B8)],
  );

  /// The one solid lit card of a page burns in sand by day as well.
  static const List<Color> sandLamp = <Color>[
    Color(0xFFF3EAFB),
    Color(0xFFDABBF3),
    Color(0xFFC388D9),
  ];
  static const Color onSandLamp = Color(0xFF331441);

  static AuraLight of(BuildContext context) =>
      inBrightness(Theme.of(context).brightness);

  static AuraLight inBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? night : day;

  final List<Color> ground;
  final Color fieldAbove;
  final Color fieldBelow;

  final List<Color> pane;

  /// [pane] where nothing may shine through: under a row that is pushed aside, behind a bar.
  final List<Color> paper;
  final List<BoxShadow> paneShadow;

  /// The light of the lamp in the ceiling on the face of a pane and on its upper edge.
  final Color paneLamp;
  final Color edgeLamp;
  final Color edgeAbove;
  final Color edgeBelow;

  /// The pane that leads a page: a piece of the night, by day as well.
  final List<Color> stage;
  final Color stageAbove;
  final Color stageBelow;

  /// What crosses a pane whose figures have changed.
  final Color flash;

  /// The main button and what is chosen.
  final List<Color> lamp;
  final Color onLamp;
  final Color lampEdge;
  final List<BoxShadow> lampShadow;

  final List<Color> sheet;
  final Color glass;
  final Color glassEdge;
  final Color veil;

  final List<Color> bar;
  final List<Color> chosenBar;

  /// The three depths of a liquid in a bottle, from its surface down.
  final List<Color> liquid;
  final List<Color> goal;

  LinearGradient get lampGradient => lampOf(lamp);

  LinearGradient get paneGradient => _downwards(pane);

  LinearGradient get paperGradient => _downwards(paper);

  static LinearGradient _downwards(List<Color> colors) => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .44, 1],
      colors: colors);

  LinearGradient get sheetGradient => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .22],
      colors: sheet);

  LinearGradient get barGradient => LinearGradient(
      begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: bar);

  LinearGradient get chosenBarGradient => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .46, 1],
      colors: chosenBar);

  /// Lamplight falls from the upper left in every language: it is a lamp in the room, not a word.
  static LinearGradient lampOf(List<Color> colors) => LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const <double>[0, .46, 1],
      transform: const _Slanting(),
      colors: colors);
}

/// Lays a gradient that runs from left to right at a slope of sixty degrees and lets it reach both
/// corners exactly, whatever the box: on a disc as on a button as wide as the page.
class _Slanting extends GradientTransform {
  const _Slanting();

  static const double _slope = math.pi / 3;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final double reach =
        (bounds.width * math.cos(_slope) + bounds.height * math.sin(_slope)) /
            math.max(bounds.width, 1e-3);
    final Offset middle = bounds.center;

    return Matrix4.translationValues(middle.dx, middle.dy, 0)
      ..rotateZ(_slope)
      ..scaleByDouble(reach, reach, 1, 1)
      ..translateByDouble(-middle.dx, -middle.dy, 0, 1);
  }
}
