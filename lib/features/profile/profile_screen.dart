import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../models/app_models.dart';
import '../../widgets/common_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = true;

  @override
  Widget build(BuildContext context) {
    final user = UserModel.mock();

    return Scaffold(
      backgroundColor: DevClanColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildProfileHeader(user)),
          SliverToBoxAdapter(child: _buildBadges(user)),
          SliverToBoxAdapter(child: _buildSkills(user)),
          SliverToBoxAdapter(child: _buildStats(user)),
          SliverToBoxAdapter(child: _buildSettings()),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(UserModel user) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF120D20), Color(0xFF0B0F19)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          // Avatar + edit
          Stack(
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: DevClanColors.gradientPrimary,
                  boxShadow: [
                    BoxShadow(
                      color: DevClanColors.primary.withOpacity(0.5),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text('AC', style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  )),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: DevClanColors.secondary,
                    shape: BoxShape.circle,
                    border: Border.all(color: DevClanColors.background, width: 2),
                  ),
                  child: const Icon(Icons.edit, color: Colors.white, size: 14),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            user.displayName,
            style: const TextStyle(
              color: DevClanColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '@${user.username}',
            style: const TextStyle(
              color: DevClanColors.textSecondary,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 12),

          // Rank badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: DevClanColors.gradientPrimary,
              borderRadius: BorderRadius.circular(100),
              boxShadow: [
                BoxShadow(
                  color: DevClanColors.primary.withOpacity(0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('⚔️', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 6),
                Text(
                  user.rank,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Quick stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _QuickStat(value: '${user.xp}', label: 'XP'),
              _VerticalDivider(),
              _QuickStat(value: 'Lv.${user.level}', label: 'Level'),
              _VerticalDivider(),
              _QuickStat(value: '🔥${user.streak}', label: 'Streak'),
              _VerticalDivider(),
              _QuickStat(value: '${user.reputation}', label: 'Rep'),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  Widget _buildBadges(UserModel user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Badges Earned'),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: user.badges.map((badge) => GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Text(
                badge,
                style: const TextStyle(
                  color: DevClanColors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    ).animate(delay: 100.ms).fadeIn(duration: 400.ms).slideY(begin: 0.2);
  }

  Widget _buildSkills(UserModel user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Skills'),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: user.skills.map((skill) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: DevClanColors.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: DevClanColors.primary.withOpacity(0.3)),
              ),
              child: Text(
                skill,
                style: const TextStyle(
                  color: DevClanColors.primaryLight,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    ).animate(delay: 150.ms).fadeIn(duration: 400.ms).slideY(begin: 0.2);
  }

  Widget _buildStats(UserModel user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: GlassCard(
        child: Column(
          children: [
            const SectionHeader(title: 'XP to next level'),
            const SizedBox(height: 12),
            AnimatedProgressBar(value: (user.xp % 1000) / 1000),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${user.xp % 1000} / 1000 XP',
                  style: const TextStyle(color: DevClanColors.textSecondary, fontSize: 12),
                ),
                Text(
                  '${1000 - (user.xp % 1000)} XP to Lv.${user.level + 1}',
                  style: const TextStyle(color: DevClanColors.primary, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // GitHub connect
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: DevClanColors.cardBorder),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Text('🐙', style: TextStyle(fontSize: 18)),
                label: const Text(
                  'Connect GitHub',
                  style: TextStyle(color: DevClanColors.textPrimary, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: 200.ms).fadeIn(duration: 400.ms).slideY(begin: 0.2);
  }

  Widget _buildSettings() {
    final settings = [
      ('🎨', 'Appearance', null),
      ('🔔', 'Notifications', null),
      ('🔒', 'Privacy & Security', null),
      ('❓', 'Help & Support', null),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Settings'),
          const SizedBox(height: 14),
          GlassCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                // Dark mode toggle
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      const Text('🌙', style: TextStyle(fontSize: 18)),
                      const SizedBox(width: 12),
                      const Text(
                        'Dark Mode',
                        style: TextStyle(
                          color: DevClanColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Switch(
                        value: _darkMode,
                        onChanged: (v) => setState(() => _darkMode = v),
                        activeColor: DevClanColors.primary,
                      ),
                    ],
                  ),
                ),
                Divider(color: DevClanColors.cardBorder, height: 1),
                ...settings.map((s) => Column(
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Row(
                          children: [
                            Text(s.$1, style: const TextStyle(fontSize: 18)),
                            const SizedBox(width: 12),
                            Text(
                              s.$2,
                              style: const TextStyle(
                                color: DevClanColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Spacer(),
                            const Icon(Icons.chevron_right, color: DevClanColors.textTertiary, size: 20),
                          ],
                        ),
                      ),
                    ),
                    if (s != settings.last)
                      Divider(color: DevClanColors.cardBorder, height: 1),
                  ],
                )),
                Divider(color: DevClanColors.cardBorder, height: 1),
                // Logout
                InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        const Text('🚪', style: TextStyle(fontSize: 18)),
                        const SizedBox(width: 12),
                        const Text(
                          'Log Out',
                          style: TextStyle(
                            color: DevClanColors.danger,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate(delay: 250.ms).fadeIn(duration: 400.ms).slideY(begin: 0.2);
  }
}

class _QuickStat extends StatelessWidget {
  final String value;
  final String label;

  const _QuickStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: DevClanColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: DevClanColors.textSecondary, fontSize: 11),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      width: 1,
      color: DevClanColors.cardBorder,
    );
  }
}
