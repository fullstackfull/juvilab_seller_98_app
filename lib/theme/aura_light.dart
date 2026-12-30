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
    ground: <Color>[Color(0xFF1E0E2B), Color(0xFF15091D), Color(0xFF22102F)],
    fieldAbove: Color(0x1CCFBEDC),
    fieldBelow: Color(0x389B76B7),
    pane: <Color>[Color(0x5C662D91), Color(0x753A1E51), Color(0x8F2B153B)],
    paper: <Color>[Color(0xFF341C46), Color(0xFF281436), Color(0xFF231130)],
    paneShadow: <BoxShadow>[],
    paneLamp: Color(0x0DDBCDE5),
    edgeLamp: Color(0xB3EBE2EF),
    edgeAbove: Color(0x2BE3D8EB),
    edgeBelow: Color(0x0DE3D8EB),
    stage: <Color>[Color(0x5C662D91), Color(0x753A1E51), Color(0x8F2B153B)],
    stageAbove: Color(0x0FDBCDE5),
    stageBelow: Color(0x00000000),
    flash: Color(0x2BE5DCEE),
    lamp: sandLamp,
    onLamp: onSandLamp,
    lampEdge: Color(0x80F4EEF7),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x73CFBEDC),
          blurRadius: 54,
          spreadRadius: -16,
          offset: Offset(0, 14)),
    ],
    sheet: <Color>[Color(0xFF662D91), Color(0xFF662D91)],
    glass: Color(0x9E3E2154),
    glassEdge: Color(0x33EEE7F3),
    veil: Color(0x9E0B050F),
    bar: <Color>[Color(0xFFC0A8D1), Color(0xFF76469B)],
    chosenBar: <Color>[Color(0xFFEFE7F4), Color(0xFFD2C1DE), Color(0xFFB296C8)],
    liquid: <Color>[Color(0xFFEDE7F1), Color(0xFFC0A8D1), Color(0xFF662D91)],
    goal: <Color>[Color(0xFF7F52A1), Color(0xFFC0A8D1)],
  );

  static const AuraLight day = AuraLight._(
    ground: <Color>[Color(0xFFFEFDFE), Color(0xFFFAF8FB), Color(0xFFF4F1F6)],
    fieldAbove: Color(0xB3ECE4F2),
    fieldBelow: Color(0xB8D0C1DB),
    pane: <Color>[Color(0xF0FFFFFF), Color(0xD1FCFBFD), Color(0xC7F8F5FA)],
    paper: <Color>[Color(0xFFFEFEFE), Color(0xFFF9F7FC), Color(0xFFF6F3FA)],
    paneShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x40662D91),
          blurRadius: 36,
          spreadRadius: -26,
          offset: Offset(0, 26)),
      BoxShadow(color: Color(0x0D662D91), blurRadius: 1, offset: Offset(0, 1)),
    ],
    paneLamp: Color(0x33F0ECF6),
    edgeLamp: Color(0xFFFFFFFF),
    edgeAbove: Color(0xF2FFFFFF),
    edgeBelow: Color(0x1A662D91),
    stage: <Color>[Color(0xFF662D91), Color(0xFF311845), Color(0xFF29133A)],
    stageAbove: Color(0x1FDBCDE5),
    stageBelow: Color(0x579B76B7),
    flash: Color(0x57D8C8E2),
    lamp: <Color>[Color(0xFF662D91), Color(0xFF662D91), Color(0xFF662D91)],
    onLamp: Color(0xFFF9F7FB),
    lampEdge: Color(0x29FFFFFF),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x99662D91),
          blurRadius: 40,
          spreadRadius: -18,
          offset: Offset(0, 26)),
    ],
    sheet: <Color>[Color(0xFFFFFFFF), Color(0xFFFDFCFC)],
    glass: Color(0xA8FFFFFF),
    glassEdge: Color(0xE6FFFFFF),
    veil: Color(0x613A1C50),
    bar: <Color>[Color(0xFF9875B3), Color(0xFFD0BFDD)],
    chosenBar: <Color>[Color(0xFF9067AF), Color(0xFFAB8BC2), Color(0xFFBDA6D0)],
    liquid: <Color>[Color(0xFF946CB1), Color(0xFF8558A7), Color(0xFF662D91)],
    goal: <Color>[Color(0xFF662D91), Color(0xFF9875B3)],
  );

  /// The one solid lit card of a page burns in sand by day as well.
  static const List<Color> sandLamp = <Color>[
    Color(0xFFEFE7F4),
    Color(0xFFD2C1DE),
    Color(0xFFB296C8),
  ];
  static const Color onSandLamp = Color(0xFF321945);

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
