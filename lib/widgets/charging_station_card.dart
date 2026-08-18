import 'dart:ui';

import 'package:electric_car/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class ChargingStationCard extends StatelessWidget {
  const ChargingStationCard({
    super.key,
    required this.title,
    required this.directionsButton,
    required this.routeButton,
    this.height = 165,
    this.cornerRadius = 24,
    this.backgroundColor = Colors.white,
    this.mapAreaColor = const Color(0xFFEDEFF3),
    this.splitFraction = 0.5,
    this.curveStrength = 1.6,
    this.mapOpacity = 0.55,
    this.mapBlurSigma = 0.5,
  });

  final String title;

  /// The "Get Directions" button, built entirely by the caller.
  final Widget directionsButton;

  /// The circular route/navigation button, built entirely by the caller.
  final Widget routeButton;

  final double height;
  final double cornerRadius;
  final Color backgroundColor;
  final Color mapAreaColor;

  /// Fraction of the card width where the map background begins.
  final double splitFraction;
  final double curveStrength;

  /// Opacity of the map image; lower values blend it into [mapAreaColor].
  final double mapOpacity;
  final double mapBlurSigma;

  @override
  Widget build(BuildContext context) {
    final mapFlex = (splitFraction * 100).round();

    return Container(
      width: double.infinity,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(cornerRadius),
        border: Border.all(color: Colors.white, width: 6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          _MapBackground(
            splitFraction: splitFraction,
            curveStrength: curveStrength,
            areaColor: mapAreaColor,
            opacity: mapOpacity,
            blurSigma: mapBlurSigma,
          ),
          Row(
            children: [
              Expanded(flex: mapFlex, child: _buildInfo()),
              Expanded(
                flex: 100 - mapFlex,
                child: Center(child: routeButton),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfo() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 20, bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 1.25,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          directionsButton,
        ],
      ),
    );
  }
}

class _MapBackground extends StatelessWidget {
  const _MapBackground({
    required this.splitFraction,
    required this.curveStrength,
    required this.areaColor,
    required this.opacity,
    required this.blurSigma,
  });

  final double splitFraction;
  final double curveStrength;
  final Color areaColor;
  final double opacity;
  final double blurSigma;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _CurvedSplitClipper(
        splitFraction: splitFraction,
        curveStrength: curveStrength,
      ),
      child: Container(
        color: areaColor,
        child: SizedBox.expand(
          child: Opacity(
            opacity: opacity,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: blurSigma,
                sigmaY: blurSigma,
                tileMode: TileMode.decal,
              ),
              child: Assets.images.maps.image(fit: BoxFit.cover),
            ),
          ),
        ),
      ),
    );
  }
}

/// Clips the right portion of a box, joined to the left portion by a
/// vertical curve centered at [splitFraction] of the width.
class _CurvedSplitClipper extends CustomClipper<Path> {
  const _CurvedSplitClipper({
    required this.splitFraction,
    required this.curveStrength,
  });

  final double splitFraction;
  final double curveStrength;

  @override
  Path getClip(Size size) {
    final splitX = size.width * splitFraction;
    final curveRadius = size.height * curveStrength;

    return Path()
      ..moveTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(splitX, size.height)
      ..arcToPoint(
        Offset(splitX, 0),
        radius: Radius.circular(curveRadius),
        clockwise: false,
      )
      ..close();
  }

  @override
  bool shouldReclip(covariant _CurvedSplitClipper oldClipper) {
    return oldClipper.splitFraction != splitFraction ||
        oldClipper.curveStrength != curveStrength;
  }
}
