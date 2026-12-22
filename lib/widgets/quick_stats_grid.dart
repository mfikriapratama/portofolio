import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/dashboard_theme.dart';

class QuickStatsGrid extends StatelessWidget {
  const QuickStatsGrid({super.key, required this.stats});

  final List<QuickStat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1000
            ? 4
            : width >= 600
            ? 2
            : 1;

        const spacing = 16.0;
        final rows = <Widget>[];

        for (var i = 0; i < stats.length; i += columns) {
          final slice = stats.skip(i).take(columns).toList();
          if (rows.isNotEmpty) {
            rows.add(const SizedBox(height: spacing));
          }

          if (columns == 1) {
            rows.add(_StatCard(stat: slice.first));
          } else {
            rows.add(
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var col = 0; col < columns; col++) ...[
                      if (col > 0) const SizedBox(width: spacing),
                      Expanded(
                        child: col < slice.length
                            ? _StatCard(stat: slice[col])
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}

class _StatCard extends StatefulWidget {
  const _StatCard({required this.stat});

  final QuickStat stat;

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _hovered = false;

  IconData _iconFor(StatKind kind) {
    switch (kind) {
      case StatKind.platform:
        return Icons.devices_rounded;
      case StatKind.projects:
        return Icons.apps_rounded;
      case StatKind.coreTech:
        return Icons.layers_outlined;
      case StatKind.release:
        return Icons.rocket_launch_outlined;
    }
  }

  Color _accentFor(StatKind kind) {
    switch (kind) {
      case StatKind.platform:
        return DashboardColors.primary;
      case StatKind.projects:
        return DashboardColors.secondary;
      case StatKind.coreTech:
        return DashboardColors.emerald;
      case StatKind.release:
        return DashboardColors.amber;
    }
  }

  @override
  Widget build(BuildContext context) {
    final stat = widget.stat;
    final accent = _accentFor(stat.kind);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: _hovered
              ? DashboardColors.surfaceElevated
              : DashboardColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? accent.withValues(alpha: 0.65)
                : DashboardColors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(_iconFor(stat.kind), size: 18, color: accent),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    stat.label,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: DashboardColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              stat.value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: DashboardColors.textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              stat.caption,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.4,
                color: DashboardColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
