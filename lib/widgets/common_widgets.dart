import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme/app_theme.dart';

// ============================================================
// GRADIENT BUTTON
// ============================================================
class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Gradient? gradient;
  final double? width;
  final double height;
  final Widget? icon;

  const GradientButton({
    super.key,
    required this.text,
    required this.onTap,
    this.gradient,
    this.width,
    this.height = 56,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? double.infinity,
        height: height,
        decoration: BoxDecoration(
          gradient: gradient ?? DevClanColors.gradientPrimary,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: DevClanColors.primary.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[icon!, const SizedBox(width: 8)],
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .scale(begin: const Offset(1, 1), curve: Curves.easeOutBack);
  }
}

// ============================================================
// GLASS CARD
// ============================================================
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final Color? borderColor;
  final Gradient? gradient;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = 20,
    this.borderColor,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: gradient ??
            LinearGradient(
              colors: [
                DevClanColors.card,
                DevClanColors.card.withOpacity(0.85),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor ?? DevClanColors.cardBorder,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ============================================================
// XP BADGE
// ============================================================
class XpBadge extends StatelessWidget {
  final int xp;
  final bool large;

  const XpBadge({super.key, required this.xp, this.large = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? 16 : 10,
        vertical: large ? 8 : 5,
      ),
      decoration: BoxDecoration(
        gradient: DevClanColors.gradientPrimary,
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: DevClanColors.primary.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('⚡', style: TextStyle(fontSize: large ? 16 : 12)),
          const SizedBox(width: 4),
          Text(
            '+$xp XP',
            style: TextStyle(
              color: Colors.white,
              fontSize: large ? 15 : 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// DIFFICULTY CHIP
// ============================================================
class DifficultyChip extends StatelessWidget {
  final String difficulty;

  const DifficultyChip({super.key, required this.difficulty});

  Color get color {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return DevClanColors.success;
      case 'medium':
        return DevClanColors.warning;
      case 'hard':
        return DevClanColors.danger;
      default:
        return DevClanColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        difficulty,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ============================================================
// AVATAR STACK
// ============================================================
class AvatarStack extends StatelessWidget {
  final List<String> avatarUrls;
  final double size;

  const AvatarStack({super.key, required this.avatarUrls, this.size = 32});

  @override
  Widget build(BuildContext context) {
    final shown = avatarUrls.take(4).toList();
    return SizedBox(
      width: (shown.length * (size * 0.65)) + (size * 0.35),
      height: size,
      child: Stack(
        children: shown.asMap().entries.map((e) {
          return Positioned(
            left: e.key * (size * 0.65),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: DevClanColors.card, width: 2),
                color: DevClanColors.surface,
              ),
              child: ClipOval(
                child: Image.network(
                  e.value,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => CircleAvatar(
                    backgroundColor: DevClanColors.primary.withOpacity(0.3),
                    child: Text(
                      e.key.toString(),
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ============================================================
// PROGRESS BAR
// ============================================================
class AnimatedProgressBar extends StatelessWidget {
  final double value;
  final double height;
  final Gradient? gradient;

  const AnimatedProgressBar({
    super.key,
    required this.value,
    this.height = 8,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        height: height,
        decoration: BoxDecoration(
          color: DevClanColors.cardBorder,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOutCubic,
            width: constraints.maxWidth * value.clamp(0.0, 1.0),
            decoration: BoxDecoration(
              gradient: gradient ?? DevClanColors.gradientPrimary,
              borderRadius: BorderRadius.circular(100),
              boxShadow: [
                BoxShadow(
                  color: DevClanColors.primary.withOpacity(0.5),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// SHIMMER LOADER
// ============================================================
class ShimmerLoader extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerLoader({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: DevClanColors.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    )
        .animate(onPlay: (c) => c.repeat())
        .shimmer(
          duration: 1500.ms,
          color: DevClanColors.cardBorder.withOpacity(0.5),
        );
  }
}

// ============================================================
// SECTION HEADER
// ============================================================
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: DevClanColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (action != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              action!,
              style: const TextStyle(
                color: DevClanColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

// ============================================================
// NEON GLOW CONTAINER
// ============================================================
class NeonContainer extends StatelessWidget {
  final Widget child;
  final Color glowColor;
  final double glowIntensity;

  const NeonContainer({
    super.key,
    required this.child,
    this.glowColor = DevClanColors.primary,
    this.glowIntensity = 0.5,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: glowColor.withOpacity(glowIntensity),
            blurRadius: 30,
            spreadRadius: -5,
          ),
        ],
      ),
      child: child,
    );
  }
}
