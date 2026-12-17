import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/dashboard_theme.dart';
import '../widgets/experience_section.dart';
import '../widgets/profile_header_card.dart';
import '../widgets/projects_section.dart';
import '../widgets/quick_stats_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/skills_section.dart';

class PortfolioDashboardPage extends StatefulWidget {
  const PortfolioDashboardPage({super.key});

  @override
  State<PortfolioDashboardPage> createState() => _PortfolioDashboardPageState();
}

class _PortfolioDashboardPageState extends State<PortfolioDashboardPage> {
  final _summaryKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  int? _activeTabIndex;

  Future<void> _scrollToSection(int index, GlobalKey key) async {
    setState(() => _activeTabIndex = index);
    final targetContext = key.currentContext;
    if (targetContext == null) return;
    await Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
      alignment: 0.04,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDesktop = screenWidth >= 800;
    final horizontalPadding = isDesktop ? 32.0 : 16.0;
    final verticalPadding = isDesktop ? 28.0 : 18.0;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(-0.85, -1.0),
            radius: 1.35,
            colors: [
              Color(0xFF13223D),
              DashboardColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: SelectionArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: verticalPadding,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _DashboardTopBar(
                        activeIndex: _activeTabIndex,
                        onNavigate: _scrollToSection,
                        summaryKey: _summaryKey,
                        skillsKey: _skillsKey,
                        projectsKey: _projectsKey,
                        experienceKey: _experienceKey,
                      ),
                      const SizedBox(height: 18),
                      const ProfileHeaderCard(profile: PortfolioData.profile),
                      const SizedBox(height: 28),
                      KeyedSubtree(
                        key: _summaryKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SectionHeader(
                              title: PortfolioData.labels.quickStatsTitle,
                              icon: Icons.insights_rounded,
                            ),
                            const SizedBox(height: 16),
                            const QuickStatsGrid(
                              stats: PortfolioData.quickStats,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      KeyedSubtree(
                        key: _skillsKey,
                        child: SkillsSection(
                          title: PortfolioData.labels.techStackTitle,
                          subtitle: PortfolioData.labels.techStackSubtitle,
                          groups: PortfolioData.skillGroups,
                        ),
                      ),
                      const SizedBox(height: 32),
                      KeyedSubtree(
                        key: _projectsKey,
                        child: ProjectsSection(
                          title: PortfolioData.labels.projectsTitle,
                          subtitle: PortfolioData.labels.projectsSubtitle,
                          projects: PortfolioData.projects,
                        ),
                      ),
                      const SizedBox(height: 32),
                      KeyedSubtree(
                        key: _experienceKey,
                        child: ExperienceSection(
                          title: PortfolioData.labels.experienceTitle,
                          subtitle: PortfolioData.labels.experienceSubtitle,
                          experiences: PortfolioData.experiences,
                        ),
                      ),
                      const SizedBox(height: 36),
                      const Divider(color: DashboardColors.border, height: 1),
                      const SizedBox(height: 20),
                      Center(
                        child: Text(
                          PortfolioData.labels.footerNote,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: DashboardColors.textMuted,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardTopBar extends StatelessWidget {
  const _DashboardTopBar({
    required this.activeIndex,
    required this.onNavigate,
    required this.summaryKey,
    required this.skillsKey,
    required this.projectsKey,
    required this.experienceKey,
  });

  final int? activeIndex;
  final Future<void> Function(int index, GlobalKey key) onNavigate;
  final GlobalKey summaryKey;
  final GlobalKey skillsKey;
  final GlobalKey projectsKey;
  final GlobalKey experienceKey;

  @override
  Widget build(BuildContext context) {
    final navItems = <(String, GlobalKey)>[
      ('Ringkasan', summaryKey),
      ('Tech Stack', skillsKey),
      ('Projects', projectsKey),
      ('Experience', experienceKey),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: DashboardColors.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: DashboardColors.primary.withValues(alpha: 0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: DashboardColors.primary.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 10,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: DashboardColors.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: DashboardColors.primary.withValues(alpha: 0.8),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Flexible(
                child: Text(
                  'Portfolio Dashboard',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: DashboardColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < navItems.length; i++)
                _NeonNavTab(
                  label: navItems[i].$1,
                  isActive: activeIndex == i,
                  onTap: () => onNavigate(i, navItems[i].$2),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NeonNavTab extends StatefulWidget {
  const _NeonNavTab({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_NeonNavTab> createState() => _NeonNavTabState();
}

class _NeonNavTabState extends State<_NeonNavTab> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = _hovered || widget.isActive;
    final fillGradient = _hovered
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              DashboardColors.primary.withValues(alpha: 0.38),
              DashboardColors.secondary.withValues(alpha: 0.34),
            ],
          )
        : widget.isActive
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  DashboardColors.primary.withValues(alpha: 0.24),
                  DashboardColors.secondary.withValues(alpha: 0.2),
                ],
              )
            : null;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: fillGradient == null ? DashboardColors.surfaceElevated : null,
          gradient: fillGradient,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: highlighted
                ? DashboardColors.primary
                : DashboardColors.primary.withValues(alpha: 0.5),
            width: highlighted ? 1.2 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: DashboardColors.primary.withValues(
                alpha: _hovered
                    ? 0.45
                    : widget.isActive
                        ? 0.3
                        : 0.16,
              ),
              blurRadius: _hovered ? 14 : 9,
              spreadRadius: _hovered ? 0.5 : 0,
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(999),
            splashColor: DashboardColors.primary.withValues(alpha: 0.25),
            highlightColor: DashboardColors.primary.withValues(alpha: 0.12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: highlighted
                      ? DashboardColors.textPrimary
                      : const Color(0xFFBAE6FD),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
