import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/dashboard_theme.dart';
import 'section_header.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.groups,
  });

  final String title;
  final String subtitle;
  final List<SkillGroup> groups;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          subtitle: subtitle,
          icon: Icons.terminal_rounded,
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 900;
            const spacing = 16.0;

            if (!isDesktop) {
              return Column(
                children: [
                  for (var i = 0; i < groups.length; i++) ...[
                    if (i > 0) const SizedBox(height: spacing),
                    _SkillGroupCard(group: groups[i]),
                  ],
                ],
              );
            }

            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < groups.length; i++) ...[
                    if (i > 0) const SizedBox(width: spacing),
                    Expanded(child: _SkillGroupCard(group: groups[i])),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _SkillGroupCard extends StatefulWidget {
  const _SkillGroupCard({required this.group});

  final SkillGroup group;

  @override
  State<_SkillGroupCard> createState() => _SkillGroupCardState();
}

class _SkillGroupCardState extends State<_SkillGroupCard> {
  bool _hovered = false;

  IconData _iconFor(SkillGroupKind kind) {
    switch (kind) {
      case SkillGroupKind.mobile:
        return Icons.phone_iphone_rounded;
      case SkillGroupKind.stateAndNetworking:
        return Icons.hub_outlined;
      case SkillGroupKind.backend:
        return Icons.dns_outlined;
    }
  }

  Color _accentFor(SkillGroupKind kind) {
    switch (kind) {
      case SkillGroupKind.mobile:
        return DashboardColors.primary;
      case SkillGroupKind.stateAndNetworking:
        return DashboardColors.secondary;
      case SkillGroupKind.backend:
        return DashboardColors.emerald;
    }
  }

  @override
  Widget build(BuildContext context) {
    final group = widget.group;
    final accent = _accentFor(group.kind);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: double.infinity,
        padding: const EdgeInsets.all(20),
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
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(_iconFor(group.kind), size: 18, color: accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    group.title,
                    style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      color: DashboardColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              group.subtitle,
              style: const TextStyle(
                fontSize: 13,
                height: 1.45,
                color: DashboardColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: group.skills
                  .map(
                    (skill) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: DashboardColors.surfaceElevated,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: DashboardColors.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              skill,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: DashboardColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
