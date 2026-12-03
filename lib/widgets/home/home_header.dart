import 'package:flutter/material.dart';
import 'package:divedatapro/theme.dart';

/// Ocean banner with the greeting, closed by a wave that blends into the page.
class HomeHeader extends StatelessWidget {
  final String userName;

  const HomeHeader({super.key, required this.userName});

  /// Color of the navigation app bar so it merges with the top of the banner.
  static Color topColor(Brightness brightness) => brightness == Brightness.dark
      ? DarkModeColors.midnightBlue
      : LightModeColors.lightPrimary;

  static Color _bottomColor(Brightness brightness) =>
      brightness == Brightness.dark
          ? DarkModeColors.deepOceanBlue
          : LightModeColors.lightSecondary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [topColor(theme.brightness), _bottomColor(theme.brightness)],
        ),
      ),
      child: CustomPaint(
        painter: _WavePainter(pageColor: theme.scaffoldBackgroundColor),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.xxl,
          ),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hola, $userName!',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineMedium?.semiBold
                      .withColor(Colors.white),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '¿Listo para tu próxima inmersión?',
                  style: theme.textTheme.bodyLarge
                      ?.withColor(Colors.white.withValues(alpha: 0.85)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final Color pageColor;

  const _WavePainter({required this.pageColor});

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final contour = Paint()..color = Colors.white.withValues(alpha: 0.05);

    // Two faint depth contours behind the greeting.
    for (final level in const [0.18, 0.46]) {
      final y = height * level;
      canvas.drawPath(
        Path()
          ..moveTo(0, y)
          ..cubicTo(width * 0.3, y - 22, width * 0.45, y + 28, width * 0.72, y)
          ..cubicTo(width * 0.86, y - 14, width * 0.95, y + 8, width, y)
          ..lineTo(width, height)
          ..lineTo(0, height)
          ..close(),
        contour,
      );
    }

    final edge = height - 20;
    canvas.drawPath(
      Path()
        ..moveTo(0, edge)
        ..cubicTo(width * 0.18, edge + 18, width * 0.3, edge - 12, width * 0.46,
            edge + 2)
        ..cubicTo(
            width * 0.64, edge + 18, width * 0.78, edge - 2, width, edge + 6)
        ..lineTo(width, height + 1)
        ..lineTo(0, height + 1)
        ..close(),
      Paint()..color = pageColor,
    );
  }

  @override
  bool shouldRepaint(_WavePainter oldDelegate) =>
      oldDelegate.pageColor != pageColor;
}
