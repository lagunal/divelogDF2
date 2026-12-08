import 'package:flutter/material.dart';
import 'package:divedatapro/models/dive_session.dart';
import 'package:divedatapro/theme.dart';
import 'package:divedatapro/widgets/home/depth_bar.dart';
import 'package:divedatapro/widgets/home/dive_formats.dart';
import 'package:divedatapro/widgets/home/home_card.dart';

/// Compact logbook row with a relative depth bar.
class RecentDiveRow extends StatelessWidget {
  final DiveSession dive;
  final double deepest;
  final VoidCallback onTap;

  const RecentDiveRow({
    super.key,
    required this.dive,
    required this.deepest,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return HomeCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.sm + AppSpacing.xs),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: primary.withValues(alpha: 0.1),
            child: Icon(Icons.scuba_diving, size: 22, color: primary),
          ),
          const SizedBox(width: AppSpacing.sm + AppSpacing.xs),
          Expanded(child: _Details(dive: dive, deepest: deepest)),
          const SizedBox(width: AppSpacing.xs),
          Icon(Icons.chevron_right, color: theme.colorScheme.outline),
        ],
      ),
    );
  }
}

class _Details extends StatelessWidget {
  final DiveSession dive;
  final double deepest;

  const _Details({required this.dive, required this.deepest});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                dive.buque,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.semiBold,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              formatDiveDate(dive.horaEntrada),
              style: theme.textTheme.labelSmall?.withColor(muted),
            ),
          ],
        ),
        Text(
          dive.lugarBuceo,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodyMedium?.withColor(muted),
        ),
        const SizedBox(height: AppSpacing.xs),
        Row(
          children: [
            Expanded(
              child: DepthBar(depth: dive.maximaProfundidad, deepest: deepest),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              formatDepth(dive.maximaProfundidad),
              style: theme.textTheme.labelMedium?.semiBold.copyWith(
                color: theme.colorScheme.primary,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
