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
  final _scrollController = ScrollController();
  final _profileKey = GlobalKey();
  final _summaryKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _revealedSections = <GlobalKey>{};
  final _animatedSections = <GlobalKey>{};
  int? _activeTabIndex;
  bool _revealCheckScheduled = false;
  bool _animateRevealCheck = false;
  double _lastScrollOffset = 0;

  List<GlobalKey> get _sectionKeys => [
    _profileKey,
    _summaryKey,
    _skillsKey,
    _projectsKey,
    _experienceKey,
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scheduleRevealCheck);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _lastScrollOffset = _scrollController.position.pixels;
      _updateVisibleSections(animate: false);
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scheduleRevealCheck);
    _scrollController.dispose();
    super.dispose();
  }

  void _scheduleRevealCheck() {
    final offset = _scrollController.position.pixels;
    if (offset > _lastScrollOffset) _animateRevealCheck = true;
    _lastScrollOffset = offset;

    if (_revealCheckScheduled) return;
    _revealCheckScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _revealCheckScheduled = false;
      final animate = _animateRevealCheck;
      _animateRevealCheck = false;
      if (mounted) _updateVisibleSections(animate: animate);
    });
  }

  void _updateVisibleSections({required bool animate}) {
    if (!_scrollController.hasClients) return;

    final viewport =
        _scrollController.position.context.storageContext.findRenderObject()
            as RenderBox?;
    if (viewport == null || !viewport.hasSize) return;

    final viewportTop = viewport.localToGlobal(Offset.zero).dy;
    final viewportBottom = viewportTop + viewport.size.height;
    final newlyVisible = <GlobalKey>[];

    for (final key in _sectionKeys) {
      if (_revealedSections.contains(key)) continue;

      final section = key.currentContext?.findRenderObject() as RenderBox?;
      if (section == null || !section.hasSize) continue;

      final sectionTop = section.localToGlobal(Offset.zero).dy;
      final sectionBottom = sectionTop + section.size.height;
      if (sectionBottom > viewportTop && sectionTop < viewportBottom) {
        newlyVisible.add(key);
      }
    }

    if (newlyVisible.isNotEmpty) {
      setState(() {
        _revealedSections.addAll(newlyVisible);
        if (animate) _animatedSections.addAll(newlyVisible);
      });
    }
  }

  Widget _revealSection(GlobalKey key, Widget child) {
    final isRevealed = _revealedSections.contains(key);
    final duration = _animatedSections.contains(key)
        ? const Duration(seconds: 2)
        : Duration.zero;
    const curve = Curves.easeOutCubic;

    return KeyedSubtree(
      key: key,
      child: AnimatedOpacity(
        opacity: isRevealed ? 1 : 0,
        duration: duration,
        curve: curve,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 20, end: isRevealed ? 0 : 20),
          duration: duration,
          curve: curve,
          builder: (context, offsetY, animatedChild) => Transform.translate(
            offset: Offset(0, offsetY),
            child: animatedChild,
          ),
          child: child,
        ),
      ),
    );
  }

  Future<void> _scrollToSection(int index, GlobalKey key) async {
    setState(() => _activeTabIndex = index);
    final targetContext = key.currentContext;
    if (targetContext == null || !_scrollController.hasClients) return;

    final targetBox = targetContext.findRenderObject() as RenderBox?;
    final scrollBox =
        _scrollController.position.context.storageContext.findRenderObject()
            as RenderBox?;
    if (targetBox == null || scrollBox == null) return;

    // Hitung posisi Y section relatif terhadap viewport scroll
    final targetOffsetInViewport = targetBox
        .localToGlobal(Offset.zero, ancestor: scrollBox)
        .dy;

    // Tambahkan padding atas sedikit (20px) agar tidak terlalu menempel di tepi layar
    const topMargin = 20.0;
    final desiredOffset =
        _scrollController.offset + targetOffsetInViewport - topMargin;

    // Clamp agar tidak melebihi batas atas/bawah halaman
    final clampedOffset = desiredOffset.clamp(
      _scrollController.position.minScrollExtent,
      _scrollController.position.maxScrollExtent,
    );

    await _scrollController.animateTo(
      clampedOffset,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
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
            colors: [Color(0xFF13223D), DashboardColors.background],
          ),
        ),
        child: SafeArea(
          child: SelectionArea(
            child: SingleChildScrollView(
              controller: _scrollController,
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
                      _revealSection(
                        _profileKey,
                        const ProfileHeaderCard(profile: PortfolioData.profile),
                      ),
                      const SizedBox(height: 28),
                      _revealSection(
                        _summaryKey,
                        Column(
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
                      _revealSection(
                        _skillsKey,
                        SkillsSection(
                          title: PortfolioData.labels.techStackTitle,
                          subtitle: PortfolioData.labels.techStackSubtitle,
                          groups: PortfolioData.skillGroups,
                        ),
                      ),
                      const SizedBox(height: 32),
                      _revealSection(
                        _projectsKey,
                        ProjectsSection(
                          title: PortfolioData.labels.projectsTitle,
                          subtitle: PortfolioData.labels.projectsSubtitle,
                          projects: PortfolioData.projects,
                        ),
                      ),
                      const SizedBox(height: 32),
                      _revealSection(
                        _experienceKey,
                        ExperienceSection(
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
