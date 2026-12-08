import 'package:flutter/material.dart';
import 'package:divedatapro/theme.dart';

/// Horizontal bar comparing one dive's depth with the diver's deepest dive.
class DepthBar extends StatelessWidget {
  final double depth;
  final double deepest;
  final double height;

  const DepthBar({
    super.key,
    required this.depth,
    required this.deepest,
    this.height = 6,
  });

  double get _fraction =>
      deepest > 0 ? (depth / deepest).clamp(0.0, 1.0).toDouble() : 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(height);

    return Semantics(
      label: 'Profundidad relativa a tu inmersión más profunda',
      value: '${(_fraction * 100).round()} %',
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: theme.colorScheme.outline.withValues(alpha: 0.16),
          borderRadius: radius,
        ),
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: _fraction,
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                colors: [
                  LightModeColors.turquoise,
                  isDark
                      ? DarkModeColors.darkSecondary
                      : theme.colorScheme.primary,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
