import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Navigate after 3 seconds
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted) context.go('/onboarding');
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DevClanColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0B0F19), Color(0xFF0F1328)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            // Background glow effect
            Center(
              child: AnimatedBuilder(
                animation: _pulseController,
                builder: (_, __) => Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: DevClanColors.primary.withOpacity(
                          0.1 + _pulseController.value * 0.1,
                        ),
                        blurRadius: 100,
                        spreadRadius: 40,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo
                  _buildLogo(),
                  const SizedBox(height: 24),

                  // App name
                  _buildAppName(),
                  const SizedBox(height: 8),

                  // Tagline
                  const Text(
                    'AI-Powered Social Learning',
                    style: TextStyle(
                      color: DevClanColors.textSecondary,
                      fontSize: 14,
                      letterSpacing: 1.5,
                    ),
                  )
                      .animate(delay: 600.ms)
                      .fadeIn(duration: 600.ms)
                      .slideY(begin: 0.3),

                  const SizedBox(height: 60),

                  // Loading indicator
                  _buildLoader(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        gradient: DevClanColors.gradientPrimary,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: DevClanColors.primary.withOpacity(0.5),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'D⚡',
          style: TextStyle(fontSize: 40, color: Colors.white),
        ),
      ),
    )
        .animate()
        .scale(
          begin: const Offset(0.5, 0.5),
          duration: 600.ms,
          curve: Curves.elasticOut,
        )
        .fadeIn(duration: 400.ms);
  }

  Widget _buildAppName() {
    return ShaderMask(
      shaderCallback: (bounds) => DevClanColors.gradientPrimary.createShader(bounds),
      child: const Text(
        'DevClan',
        style: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          letterSpacing: -1,
        ),
      ),
    )
        .animate(delay: 300.ms)
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.3, curve: Curves.easeOutCubic);
  }

  Widget _buildLoader() {
    return SizedBox(
      width: 40,
      height: 4,
      child: LinearProgressIndicator(
        backgroundColor: DevClanColors.cardBorder,
        valueColor: const AlwaysStoppedAnimation(DevClanColors.primary),
        borderRadius: BorderRadius.circular(2),
      ),
    ).animate(delay: 800.ms).fadeIn(duration: 400.ms);
  }
}
