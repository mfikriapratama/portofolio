import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../data/shared_string.dart';
import '../pages/project_preview_page.dart';
import '../theme/dashboard_theme.dart';
import '../utils/web_link_helper.dart';
import 'section_header.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.projects,
  });

  final String title;
  final String subtitle;
  final List<ProjectItem> projects;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          subtitle: subtitle,
          icon: Icons.rocket_launch_outlined,
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final columns = width >= 1020
                ? (projects.length % 3 == 0 ? 3 : 2)
                : width >= 760
                ? 2
                : 1;
            const spacing = 16.0;

            if (columns == 1) {
              return Column(
                children: [
                  for (var i = 0; i < projects.length; i++) ...[
                    if (i > 0) const SizedBox(height: spacing),
                    _ProjectCard(
                      project: projects[i],
                      stretchToEqualHeight: false,
                    ),
                  ],
                ],
              );
            }

            final rows = <Widget>[];
            for (var i = 0; i < projects.length; i += columns) {
              final slice = projects.skip(i).take(columns).toList();
              if (rows.isNotEmpty) {
                rows.add(const SizedBox(height: spacing));
              }
              rows.add(
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var col = 0; col < slice.length; col++) ...[
                        if (col > 0) const SizedBox(width: spacing),
                        Expanded(
                          child: _ProjectCard(
                            project: slice[col],
                            stretchToEqualHeight: slice.length > 1,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: rows,
            );
          },
        ),
      ],
    );
  }
}

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({
    required this.project,
    required this.stretchToEqualHeight,
  });

  final ProjectItem project;
  final bool stretchToEqualHeight;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  IconData _iconFor(ProjectKind kind) {
    switch (kind) {
      case ProjectKind.ecommerce:
        return Icons.shopping_bag_outlined;
      case ProjectKind.enterprise:
        return Icons.corporate_fare_rounded;
      case ProjectKind.umkm:
        return Icons.storefront_outlined;
      case ProjectKind.attendance:
        return Icons.my_location_rounded;
      case ProjectKind.productivity:
        return Icons.fact_check_outlined;
      case ProjectKind.fintech:
        return Icons.payments_outlined;
      case ProjectKind.logistics:
        return Icons.local_shipping_outlined;
      case ProjectKind.banking:
        return Icons.account_balance_outlined;
      case ProjectKind.edtech:
        return Icons.translate_rounded;
    }
  }

  Color _accentFor(ProjectKind kind) {
    switch (kind) {
      case ProjectKind.ecommerce:
        return DashboardColors.primary;
      case ProjectKind.enterprise:
        return DashboardColors.emerald;
      case ProjectKind.umkm:
        return DashboardColors.amber;
      case ProjectKind.attendance:
        return DashboardColors.secondary;
      case ProjectKind.productivity:
        return DashboardColors.primary;
      case ProjectKind.fintech:
        return DashboardColors.primary;
      case ProjectKind.logistics:
        return DashboardColors.amber;
      case ProjectKind.banking:
        return DashboardColors.emerald;
      case ProjectKind.edtech:
        return DashboardColors.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final accent = _accentFor(project.kind);
    final hasScreenshots = project.screenshots.isNotEmpty;

    final cardContent = Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(_iconFor(project.kind), size: 20, color: accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      project.category,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: accent,
                      ),
                    ),
                    _ProjectStatusBadge(status: project.status),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            project.name,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: DashboardColors.textPrimary,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            project.description,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.55,
              color: DashboardColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          for (final item in project.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 12.5,
                        height: 1.45,
                        color: DashboardColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (widget.stretchToEqualHeight) const Spacer(),
          const SizedBox(height: 14),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: project.techBadges
                .map(
                  (badge) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: accent.withValues(alpha: 0.28)),
                    ),
                    child: Text(
                      badge,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: accent,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          if ((project.clientLabel != null && project.clientUrl != null) ||
              project.appStoreUrl != null ||
              project.playStoreUrl != null ||
              hasScreenshots) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (project.clientLabel != null && project.clientUrl != null)
                  _ProjectExternalLinkChip(
                    label: project.clientLabel!,
                    url: project.clientUrl!,
                    accent: accent,
                    prefix: 'Client',
                  ),
                if (project.appStoreUrl != null)
                  _ProjectExternalLinkChip(
                    label: SharedString.appStore,
                    url: project.appStoreUrl!,
                    accent: accent,
                  ),
                if (project.playStoreUrl != null)
                  _ProjectExternalLinkChip(
                    label: SharedString.playStore,
                    url: project.playStoreUrl!,
                    accent: accent,
                  ),
                if (hasScreenshots)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Lihat Detail',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _hovered ? accent : DashboardColors.textMuted,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_outward_rounded,
                        size: 14,
                        color: _hovered ? accent : DashboardColors.textMuted,
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ],
      ),
    );

    return MouseRegion(
      cursor: hasScreenshots
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: double.infinity,
        decoration: BoxDecoration(
          color: _hovered
              ? DashboardColors.surfaceElevated
              : DashboardColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _hovered
                ? accent.withValues(alpha: 0.65)
                : DashboardColors.border,
          ),
        ),
        child: hasScreenshots
            ? Material(
                type: MaterialType.transparency,
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ProjectPreviewPage(
                          project: project,
                          accent: accent,
                        ),
                      ),
                    );
                  },
                  child: cardContent,
                ),
              )
            : cardContent,
      ),
    );
  }
}

class _ProjectStatusBadge extends StatelessWidget {
  const _ProjectStatusBadge({required this.status});

  final ProjectStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, label) = switch (status) {
      ProjectStatus.dev => (DashboardColors.red, 'Development'),
      ProjectStatus.production => (DashboardColors.emerald, 'Production'),
      ProjectStatus.productionInternal => (
        DashboardColors.emerald,
        'Production · Internal',
      ),
      ProjectStatus.productionDiscontinued => (
        DashboardColors.primary,
        'Production · Discontinued',
      ),
      ProjectStatus.prototype => (DashboardColors.amber, 'Prototype'),
      ProjectStatus.prototypeUat => (DashboardColors.amber, 'Prototype / UAT'),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.42)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectExternalLinkChip extends StatelessWidget {
  const _ProjectExternalLinkChip({
    required this.label,
    required this.url,
    required this.accent,
    this.prefix,
  });

  final String label;
  final String url;
  final Color accent;
  final String? prefix;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: url,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: () => openExternalLink(
            context,
            label: prefix == null ? label : '$prefix $label',
            clipboardValue: url,
            url: url,
          ),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: DashboardColors.surfaceElevated,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: accent.withValues(alpha: 0.35)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.language_rounded, size: 14, color: accent),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    prefix == null ? label : '$prefix: $label',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: DashboardColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Icon(Icons.open_in_new_rounded, size: 13, color: accent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
