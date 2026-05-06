import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class VibeScreen extends StatelessWidget {
  const VibeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DevClanColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Header
              const Text(
                'Choose your\nvibe 🎯',
                style: TextStyle(
                  color: DevClanColors.textPrimary,
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                  letterSpacing: -0.5,
                ),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2),

              const SizedBox(height: 8),

              const Text(
                'How do you prefer to learn and grow?',
                style: TextStyle(
                  color: DevClanColors.textSecondary,
                  fontSize: 16,
                ),
              ).animate(delay: 100.ms).fadeIn(duration: 400.ms),

              const Spacer(),

              // Lone Wolf Card
              _VibeCard(
                emoji: '🐺',
                title: 'Lone Wolf',
                subtitle: 'Use AI tools solo',
                description:
                    'Learn at your own pace with your personal AI mentor. Deep focus, no distractions.',
                gradient: const LinearGradient(
                  colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                tags: const ['AI Mentor', 'Solo Challenges', 'Self-paced'],
                delay: 200,
                onTap: () => context.go('/home'),
              ),

              const SizedBox(height: 16),

              // Join Squad Card
              _VibeCard(
                emoji: '⚔️',
                title: 'Join Squad',
                subtitle: 'Learn with a team',
                description:
                    'Join a Clan of developers. Build together, compete together, grow together.',
                gradient: const LinearGradient(
                  colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                tags: const ['Clan Access', 'Team Sprints', 'Voice Rooms'],
                delay: 300,
                onTap: () => context.go('/home'),
              ),

              const Spacer(),

              // Skip
              Center(
                child: GestureDetector(
                  onTap: () => context.go('/home'),
                  child: const Text(
                    'I\'ll decide later',
                    style: TextStyle(
                      color: DevClanColors.textTertiary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ).animate(delay: 400.ms).fadeIn(duration: 400.ms),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _VibeCard extends StatefulWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final String description;
  final LinearGradient gradient;
  final List<String> tags;
  final int delay;
  final VoidCallback onTap;

  const _VibeCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.gradient,
    required this.tags,
    required this.delay,
    required this.onTap,
  });

  @override
  State<_VibeCard> createState() => _VibeCardState();
}

class _VibeCardState extends State<_VibeCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: widget.gradient.colors.first.withOpacity(0.4),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(widget.emoji,
                      style: const TextStyle(fontSize: 40)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.arrow_forward_rounded,
                        color: Colors.white, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.subtitle,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.description,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: widget.tags.map((tag) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    tag,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )).toList(),
              ),
            ],
          ),
        ),
      ),
    ).animate(delay: widget.delay.ms).fadeIn(duration: 400.ms).slideY(begin: 0.2);
  }
}
