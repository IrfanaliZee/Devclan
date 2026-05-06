import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  bool _isLoading = false;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _handleAuth() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _isLoading = false);
      context.go('/vibe');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DevClanColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Header
              _buildHeader(),
              const SizedBox(height: 40),

              // Social logins
              _buildSocialLogins(),
              const SizedBox(height: 28),

              // Divider
              _buildDivider(),
              const SizedBox(height: 28),

              // Form
              _buildForm(),
              const SizedBox(height: 24),

              // Submit
              _isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: DevClanColors.primary,
                        strokeWidth: 2,
                      ),
                    )
                  : GradientButton(
                      text: _isLogin ? 'Sign In' : 'Create Account',
                      onTap: _handleAuth,
                    ),

              const SizedBox(height: 24),

              // Toggle
              Center(
                child: GestureDetector(
                  onTap: () => setState(() => _isLogin = !_isLogin),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: _isLogin
                              ? "Don't have an account? "
                              : 'Already have an account? ',
                          style: const TextStyle(color: DevClanColors.textSecondary),
                        ),
                        TextSpan(
                          text: _isLogin ? 'Sign Up' : 'Sign In',
                          style: const TextStyle(
                            color: DevClanColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: DevClanColors.gradientPrimary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(
            child: Text('D⚡', style: TextStyle(fontSize: 24, color: Colors.white)),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          _isLogin ? 'Welcome back! 👋' : 'Join DevClan 🚀',
          style: const TextStyle(
            color: DevClanColors.textPrimary,
            fontSize: 28,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _isLogin
              ? 'Sign in to continue your learning journey.'
              : 'Create your account and start leveling up.',
          style: const TextStyle(
            color: DevClanColors.textSecondary,
            fontSize: 15,
          ),
        ),
      ],
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2);
  }

  Widget _buildSocialLogins() {
    return Column(
      children: [
        _SocialButton(
          icon: '🌐',
          label: 'Continue with Google',
          onTap: _handleAuth,
        ),
        const SizedBox(height: 12),
        _SocialButton(
          icon: '🍎',
          label: 'Continue with Apple',
          onTap: _handleAuth,
        ),
        const SizedBox(height: 12),
        _SocialButton(
          icon: '🐙',
          label: 'Continue with GitHub',
          onTap: _handleAuth,
        ),
      ],
    ).animate(delay: 100.ms).fadeIn(duration: 400.ms).slideY(begin: 0.2);
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: DevClanColors.cardBorder)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'or with email',
            style: TextStyle(color: DevClanColors.textTertiary, fontSize: 13),
          ),
        ),
        Expanded(child: Container(height: 1, color: DevClanColors.cardBorder)),
      ],
    );
  }

  Widget _buildForm() {
    return Column(
      children: [
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(color: DevClanColors.textPrimary),
          decoration: const InputDecoration(
            hintText: 'Email address',
            prefixIcon: Icon(Icons.mail_outline, color: DevClanColors.textTertiary),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _passwordController,
          obscureText: true,
          style: const TextStyle(color: DevClanColors.textPrimary),
          decoration: const InputDecoration(
            hintText: 'Password',
            prefixIcon: Icon(Icons.lock_outline, color: DevClanColors.textTertiary),
          ),
        ),
        if (_isLogin) ...[
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'Forgot password?',
              style: const TextStyle(
                color: DevClanColors.primary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    ).animate(delay: 200.ms).fadeIn(duration: 400.ms);
  }
}

class _SocialButton extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: DevClanColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: DevClanColors.cardBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                color: DevClanColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
