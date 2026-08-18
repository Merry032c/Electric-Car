import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Renders native Liquid Glass (`UIGlassEffect`) on iOS via a hosted
/// `UiKitView`. Falls back to a Flutter `BackdropFilter` blur on platforms
/// without a native implementation.
class NativeLiquidGlassPill extends StatelessWidget {
  final double borderRadius;
  final String style;

  /// Tint applied to the glass so it stays visible against flat
  /// backgrounds instead of blending in. `tintColor.opacity` is ignored —
  /// use [tintOpacity] to control strength.
  final Color tintColor;
  final double tintOpacity;

  const NativeLiquidGlassPill({
    super.key,
    this.borderRadius = 25,
    this.style = 'regular',
    this.tintColor = Colors.white,
    this.tintOpacity = 0.28,
  });

  static const String _viewType = 'native-liquid-glass-view';

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return UiKitView(
        viewType: _viewType,
        creationParams: {
          'cornerRadius': borderRadius,
          'style': style,
          'tintColor': tintColor.toARGB32(),
          'tintOpacity': tintOpacity,
        },
        creationParamsCodec: const StandardMessageCodec(),
      );
    }
    return _FallbackGlassPill(borderRadius: borderRadius);
  }
}

class _FallbackGlassPill extends StatelessWidget {
  final double borderRadius;

  const _FallbackGlassPill({required this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
          ),
        ),
      ),
    );
  }
}
