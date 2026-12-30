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
    ground: <Color>[Color(0xFF0F1B29), Color(0xFF070F19), Color(0xFF0F1A29)],
    fieldAbove: Color(0x1CFCB487),
    fieldBelow: Color(0x387287A1),
    pane: <Color>[Color(0x5C3E5066), Color(0x751E2C3E), Color(0x8F111B2B)],
    paper: <Color>[Color(0xFF1C2836), Color(0xFF0F1B28), Color(0xFF0F1A2B)],
    paneShadow: <BoxShadow>[],
    paneLamp: Color(0x0DFDC7A6),
    edgeLamp: Color(0xB3FEDFCC),
    edgeAbove: Color(0x2BD3DDE7),
    edgeBelow: Color(0x0DD3DDE7),
    stage: <Color>[Color(0x5C3E5066), Color(0x751E2C3E), Color(0x8F111B2B)],
    stageAbove: Color(0x0FFDC7A6),
    stageBelow: Color(0x00000000),
    flash: Color(0x2BFDD8C2),
    lamp: sandLamp,
    onLamp: onSandLamp,
    lampEdge: Color(0x80FFE7D9),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x73FCB487),
          blurRadius: 54,
          spreadRadius: -16,
          offset: Offset(0, 14)),
    ],
    sheet: <Color>[Color(0xFF2F3F54), Color(0xFF24384E)],
    glass: Color(0x9E212F40),
    glassEdge: Color(0x33E3EAF4),
    veil: Color(0x9E04070E),
    bar: <Color>[Color(0xFF98B4D7), Color(0xFF475D79)],
    chosenBar: <Color>[Color(0xFFFCE8D9), Color(0xFFFAB991), Color(0xFFED6A1D)],
    liquid: <Color>[Color(0xFFE1EAF8), Color(0xFF98B4D7), Color(0xFF3C516A)],
    goal: <Color>[Color(0xFF516783), Color(0xFF98B4D7)],
  );

  static const AuraLight day = AuraLight._(
    ground: <Color>[Color(0xFFEEF2F7), Color(0xFFE5EAEF), Color(0xFFDCE3EE)],
    fieldAbove: Color(0xB3FEE7DB),
    fieldBelow: Color(0xB8BCC8D4),
    pane: <Color>[Color(0xF0FFFFFF), Color(0xD1F7F7FB), Color(0xC7F6F9FB)],
    paper: <Color>[Color(0xFFFEFEFE), Color(0xFFF6F7FA), Color(0xFFF5F8FC)],
    paneShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x402B3F56),
          blurRadius: 36,
          spreadRadius: -26,
          offset: Offset(0, 26)),
      BoxShadow(color: Color(0x0D2B3F55), blurRadius: 1, offset: Offset(0, 1)),
    ],
    paneLamp: Color(0x33FFE7DA),
    edgeLamp: Color(0xFFFFFFFF),
    edgeAbove: Color(0xF2FFFFFF),
    edgeBelow: Color(0x1A2B3F55),
    stage: <Color>[Color(0xFF243446), Color(0xFF172435), Color(0xFF0E1B2C)],
    stageAbove: Color(0x1FFDC7A6),
    stageBelow: Color(0x577287A1),
    flash: Color(0x57FEC19A),
    lamp: <Color>[Color(0xFF4A617F), Color(0xFF344C67), Color(0xFF0F1B2A)],
    onLamp: Color(0xFFF6F8FB),
    lampEdge: Color(0x29FFFFFF),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x990F1B2A),
          blurRadius: 40,
          spreadRadius: -18,
          offset: Offset(0, 26)),
    ],
    sheet: <Color>[Color(0xFFFFFFFF), Color(0xFFF5F7FC)],
    glass: Color(0xA8FFFFFF),
    glassEdge: Color(0xE6FFFFFF),
    veil: Color(0x611D2B3B),
    bar: <Color>[Color(0xFF72859E), Color(0xFFBAC7D6)],
    chosenBar: <Color>[Color(0xFFC6530E), Color(0xFFF66F1B), Color(0xFFFF9451)],
    liquid: <Color>[Color(0xFF697E9A), Color(0xFF566D8A), Color(0xFF33465F)],
    goal: <Color>[Color(0xFF3C526D), Color(0xFF72859E)],
  );

  /// The one solid lit card of a page burns in sand by day as well.
  static const List<Color> sandLamp = <Color>[
    Color(0xFFFCE8D9),
    Color(0xFFFAB991),
    Color(0xFFED6A1D),
  ];
  static const Color onSandLamp = Color(0xFF192535);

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
