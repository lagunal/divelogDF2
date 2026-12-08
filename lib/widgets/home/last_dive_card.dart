import 'package:flutter/material.dart';
import 'package:divedatapro/models/dive_session.dart';
import 'package:divedatapro/theme.dart';
import 'package:divedatapro/widgets/home/depth_bar.dart';
import 'package:divedatapro/widgets/home/dive_formats.dart';
import 'package:divedatapro/widgets/home/home_card.dart';

/// Featured card for the most recent dive.
class LastDiveCard extends StatelessWidget {
  final DiveSession dive;
  final double deepest;
  final VoidCallback onTap;

  const LastDiveCard({
    super.key,
    required this.dive,
    required this.deepest,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Title(dive: dive),
          const SizedBox(height: AppSpacing.md),
          _DepthGauge(depth: dive.maximaProfundidad, deepest: deepest),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: _Metric(
                  label: 'Tiempo Fondo',
                  value: formatMinutes(dive.tiempoFondo),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(child: _Metric(label: 'Agua', value: dive.tipoAgua)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const _DetailHint(),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final DiveSession dive;

  const _Title({required this.dive});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _IconLine(
                icon: Icons.directions_boat,
                color: theme.colorScheme.primary,
                text: dive.buque,
                style: theme.textTheme.titleMedium?.semiBold,
              ),
              const SizedBox(height: AppSpacing.xs),
              _IconLine(
                icon: Icons.location_on_outlined,
                color: muted,
                text: dive.lugarBuceo,
                style: theme.textTheme.bodyMedium?.withColor(muted),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        _Tinted(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: _IconLine(
            icon: Icons.calendar_today,
            color: muted,
            text: formatDiveDate(dive.horaEntrada),
            style: theme.textTheme.labelSmall?.withColor(muted),
            shrink: true,
          ),
        ),
      ],
    );
  }
}

class _IconLine extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  final TextStyle? style;
  final bool shrink;

  const _IconLine({
    required this.icon,
    required this.color,
    required this.text,
    required this.style,
    this.shrink = false,
  });

  @override
  Widget build(BuildContext context) {
    final label =
        Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: style);

    return Row(
      mainAxisSize: shrink ? MainAxisSize.min : MainAxisSize.max,
      children: [
        Icon(icon, size: shrink ? 14 : 18, color: color),
        const SizedBox(width: AppSpacing.xs),
        if (shrink) label else Expanded(child: label),
      ],
    );
  }
}

class _DepthGauge extends StatelessWidget {
  final double depth;
  final double deepest;

  const _DepthGauge({required this.depth, required this.deepest});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return _Tinted(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Profundidad máx.',
                  style: theme.textTheme.labelMedium
                      ?.withColor(theme.colorScheme.onSurfaceVariant),
                ),
              ),
              Text(
                formatDepth(depth),
                style: theme.textTheme.titleLarge?.semiBold.copyWith(
                  color: theme.colorScheme.primary,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          DepthBar(depth: depth, deepest: deepest, height: 10),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;

  const _Metric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return _Tinted(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall
                ?.withColor(theme.colorScheme.onSurfaceVariant),
          ),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.semiBold.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailHint extends StatelessWidget {
  const _DetailHint();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.secondary;

    return Row(
      children: [
        Expanded(
          child: Text(
            'Toca para ver detalle',
            style: context.textStyles.labelLarge?.withColor(color),
          ),
        ),
        Icon(Icons.arrow_forward, size: 20, color: color),
      ],
    );
  }
}

class _Tinted extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const _Tinted({required this.child, required this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: child,
    );
  }
}
