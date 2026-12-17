import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/dashboard_theme.dart';
import '../utils/web_link_helper.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({
    super.key,
    required this.profile,
  });

  final ProfileData profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: DashboardColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            DashboardColors.surfaceElevated,
            DashboardColors.surface,
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 780;
          final padding = isDesktop ? 32.0 : 22.0;

          return Padding(
            padding: EdgeInsets.all(padding),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _AvatarBadge(
                        initials: profile.initials,
                        avatarAssetPath: profile.avatarAssetPath,
                        semanticLabel: profile.name,
                        size: 96,
                      ),
                      const SizedBox(width: 28),
                      Expanded(
                        child: _ProfileDetails(profile: profile),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _AvatarBadge(
                            initials: profile.initials,
                            avatarAssetPath: profile.avatarAssetPath,
                            semanticLabel: profile.name,
                            size: 72,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _StatusChip(label: profile.availabilityLabel),
                                _LocationChip(location: profile.location),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      _ProfileDetails(
                        profile: profile,
                        hideTopChips: true,
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class _AvatarBadge extends StatelessWidget {
  const _AvatarBadge({
    required this.initials,
    required this.size,
    this.avatarAssetPath,
    this.semanticLabel,
  });

  final String initials;
  final double size;
  final String? avatarAssetPath;
  final String? semanticLabel;

  Widget _buildInitialsFallback() {
    return Center(
      child: Text(
        initials,
        style: TextStyle(
          fontSize: size * 0.34,
          fontWeight: FontWeight.w800,
          color: DashboardColors.background,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasPhoto = avatarAssetPath != null && avatarAssetPath!.isNotEmpty;

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            DashboardColors.primary,
            DashboardColors.secondary,
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x4038BDF8),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19.5),
        child: hasPhoto
            ? Image.asset(
                avatarAssetPath!,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.45),
                semanticLabel: semanticLabel,
                errorBuilder: (_, _, _) => _buildInitialsFallback(),
              )
            : _buildInitialsFallback(),
      ),
    );
  }
}

class _ProfileDetails extends StatelessWidget {
  const _ProfileDetails({
    required this.profile,
    this.hideTopChips = false,
  });

  final ProfileData profile;
  final bool hideTopChips;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!hideTopChips) ...[
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              _StatusChip(label: profile.availabilityLabel),
              _LocationChip(location: profile.location),
            ],
          ),
          const SizedBox(height: 14),
        ],
        Text(
          profile.name,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: DashboardColors.textPrimary,
            letterSpacing: -0.6,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          profile.role,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: DashboardColors.primary,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          profile.summary,
          style: const TextStyle(
            fontSize: 14.5,
            height: 1.6,
            color: DashboardColors.textSecondary,
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: profile.contacts
              .map((contact) => _ContactButton(contact: contact))
              .toList(),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: DashboardColors.emerald.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: DashboardColors.emerald.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: DashboardColors.emerald,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: DashboardColors.emerald,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationChip extends StatelessWidget {
  const _LocationChip({required this.location});

  final String location;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: DashboardColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: DashboardColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.location_on_outlined,
            size: 14,
            color: DashboardColors.textSecondary,
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              location,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: DashboardColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton({required this.contact});

  final ContactLink contact;

  IconData _iconFor(ContactKind kind) {
    switch (kind) {
      case ContactKind.github:
        return Icons.code_rounded;
      case ContactKind.linkedin:
        return Icons.work_outline_rounded;
      case ContactKind.email:
        return Icons.mail_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPrimary = contact.kind == ContactKind.email;

    if (isPrimary) {
      return Tooltip(
        message: contact.value,
        child: FilledButton.icon(
          onPressed: () => handleContactAction(context, contact),
          style: FilledButton.styleFrom(
            backgroundColor: DashboardColors.primary,
            foregroundColor: DashboardColors.background,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          icon: Icon(_iconFor(contact.kind), size: 17),
          label: Text(contact.label),
        ),
      );
    }

    return Tooltip(
      message: contact.value,
      child: OutlinedButton.icon(
        onPressed: () => handleContactAction(context, contact),
        style: OutlinedButton.styleFrom(
          foregroundColor: DashboardColors.textPrimary,
          backgroundColor: DashboardColors.surface,
          side: const BorderSide(color: DashboardColors.border),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        icon: Icon(
          _iconFor(contact.kind),
          size: 17,
          color: DashboardColors.primary,
        ),
        label: Text(contact.label),
      ),
    );
  }
}

