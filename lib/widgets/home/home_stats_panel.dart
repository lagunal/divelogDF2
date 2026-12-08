import 'package:flutter/material.dart';
import 'package:divedatapro/theme.dart';
import 'package:divedatapro/widgets/home/dive_formats.dart';
import 'package:divedatapro/widgets/home/home_card.dart';

/// Single card with the diver's totals in three columns.
class HomeStatsPanel extends StatelessWidget {
  final Map<String, dynamic> statistics;

  const HomeStatsPanel({super.key, required this.statistics});

  int get _totalDives => (statistics['totalDives'] as num?)?.toInt() ?? 0;

  /// Returns an em dash without dive data, so zeros are never misleading.
  String _format(String key, String Function(double) formatter) {
    final value = statistics[key];
    if (_totalDives == 0 || value is! num) return '—';
    return formatter(value.toDouble());
  }

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.md,
        horizontal: AppSpacing.xs,
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _Stat(
                icon: Icons.water_drop,
                value: '$_totalDives',
                label: 'Inmersiones',
              ),
            ),
            const _Separator(),
            Expanded(
              child: _Stat(
                icon: Icons.timer_outlined,
                value: _format('totalDiveTime', formatMinutes),
                label: 'Tiempo Total',
              ),
            ),
            const _Separator(),
            Expanded(
              child: _Stat(
                icon: Icons.arrow_downward,
                value: _format('deepestDive', formatDepth),
                label: 'Máx Prof.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Separator extends StatelessWidget {
  const _Separator();

  @override
  Widget build(BuildContext context) {
    return VerticalDivider(
      width: 1,
      color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _Stat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.secondary;

    return Padding(
      padding: AppSpacing.horizontalXs,
      child: Column(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: accent.withValues(alpha: 0.12),
            child: Icon(icon, size: 20, color: accent),
          ),
          const SizedBox(height: AppSpacing.sm),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: theme.textTheme.titleLarge?.semiBold.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall
                ?.withColor(theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
