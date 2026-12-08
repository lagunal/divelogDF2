import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:divedatapro/models/dive_session.dart';
import 'package:divedatapro/providers/dive_provider.dart';
import 'package:divedatapro/theme.dart';
import 'package:divedatapro/widgets/empty_state_card.dart';
import 'package:divedatapro/widgets/home/home_card.dart';
import 'package:divedatapro/widgets/home/home_header.dart';
import 'package:divedatapro/widgets/home/home_stats_panel.dart';
import 'package:divedatapro/widgets/home/last_dive_card.dart';
import 'package:divedatapro/widgets/home/recent_dive_row.dart';
import 'package:divedatapro/screens/dive_list_screen.dart';
import 'package:divedatapro/screens/add_edit_dive_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _refreshData(BuildContext context) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId != null) {
      await context.read<DiveProvider>().refreshData(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DiveProvider>(
      builder: (context, diveProvider, child) {
        if (diveProvider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Name from the Firestore profile first, then Auth, then a fallback.
        final userName = diveProvider.userProfile?.name ??
            FirebaseAuth.instance.currentUser?.displayName ??
            'Buceador';

        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () => _refreshData(context),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              children: [
                HomeHeader(userName: userName),
                Padding(
                  padding: AppSpacing.horizontalMd,
                  child: _HomeContent(
                    allDives: diveProvider.allDives,
                    recentDives: diveProvider.recentDives,
                    statistics: diveProvider.statistics,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HomeContent extends StatelessWidget {
  final List<DiveSession> allDives;
  final List<DiveSession> recentDives;
  final Map<String, dynamic> statistics;

  const _HomeContent({
    required this.allDives,
    required this.recentDives,
    required this.statistics,
  });

  void _openDiveForm(BuildContext context, [DiveSession? dive]) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditDiveScreen(existingDive: dive),
      ),
    );
  }

  void _openDiveList(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DiveListScreen()),
    );
  }

  /// The newest dive by entry time; the provider may prepend back-dated ones.
  DiveSession? get _lastDive => allDives.isEmpty
      ? null
      : allDives.reduce(
          (a, b) => b.horaEntrada.isAfter(a.horaEntrada) ? b : a,
        );

  double get _deepest => allDives.fold(
        0,
        (deepest, dive) => math.max(deepest, dive.maximaProfundidad),
      );

  @override
  Widget build(BuildContext context) {
    final lastDive = _lastDive;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.sm),
        FilledButton.icon(
          onPressed: () => _openDiveForm(context),
          icon: const Icon(Icons.add),
          label: const Text('Nueva Inmersión'),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(AppSpacing.xxl + AppSpacing.xs),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
          ),
        ),
        if (lastDive != null) ...[
          const SizedBox(height: AppSpacing.lg),
          const HomeSectionHeader(title: 'Última Inmersión'),
          const SizedBox(height: AppSpacing.sm),
          LastDiveCard(
            dive: lastDive,
            deepest: _deepest,
            onTap: () => _openDiveForm(context, lastDive),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        const HomeSectionHeader(title: 'Estadísticas'),
        const SizedBox(height: AppSpacing.sm),
        HomeStatsPanel(statistics: statistics),
        const SizedBox(height: AppSpacing.lg),
        if (recentDives.isEmpty)
          EmptyStateCard(
            icon: Icons.scuba_diving,
            title: 'No hay inmersiones',
            subtitle: 'Registra tu primera inmersión para comenzar',
            actionLabel: 'Agregar Inmersión',
            onAction: () => _openDiveForm(context),
          )
        else ...[
          HomeSectionHeader(
            title: 'Inmersiones Recientes',
            actionLabel: 'Ver todas',
            onAction: () => _openDiveList(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final dive in recentDives) ...[
            RecentDiveRow(
              dive: dive,
              deepest: _deepest,
              onTap: () => _openDiveForm(context, dive),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ],
    );
  }
}
