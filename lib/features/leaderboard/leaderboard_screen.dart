import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../models/app_models.dart';
import '../../widgets/common_widgets.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final tabs = ['Global', 'Pakistan', 'Friends', 'Clan'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final entries = LeaderboardEntry.mockGlobal();

    return Scaffold(
      backgroundColor: DevClanColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildTopThree(entries),
          _buildTabs(),
          Expanded(child: _buildList(entries)),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Leaderboard 🏆',
            style: TextStyle(
              color: DevClanColors.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Text(
            'This week\'s top coders',
            style: TextStyle(color: DevClanColors.textSecondary, fontSize: 15),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildTopThree(List<LeaderboardEntry> entries) {
    final top = entries.take(3).toList();
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2nd place
          Expanded(child: _PodiumCard(entry: top[1], height: 100)),
          const SizedBox(width: 8),
          // 1st place
          Expanded(child: _PodiumCard(entry: top[0], height: 130)),
          const SizedBox(width: 8),
          // 3rd place
          Expanded(child: _PodiumCard(entry: top[2], height: 80)),
        ],
      ),
    ).animate(delay: 100.ms).fadeIn(duration: 500.ms).slideY(begin: 0.2);
  }

  Widget _buildTabs() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      decoration: BoxDecoration(
        color: DevClanColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: DevClanColors.cardBorder),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          gradient: DevClanColors.gradientPrimary,
          borderRadius: BorderRadius.circular(12),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: DevClanColors.textTertiary,
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        tabs: tabs.map((t) => Tab(text: t)).toList(),
      ),
    );
  }

  Widget _buildList(List<LeaderboardEntry> entries) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      itemCount: entries.length,
      itemBuilder: (context, i) {
        final entry = entries[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _LeaderboardRow(entry: entry, index: i),
        );
      },
    );
  }
}

class _PodiumCard extends StatelessWidget {
  final LeaderboardEntry entry;
  final double height;

  const _PodiumCard({required this.entry, required this.height});

  @override
  Widget build(BuildContext context) {
    final isFirst = entry.rank == 1;
    return Column(
      children: [
        if (isFirst)
          const Text('👑', style: TextStyle(fontSize: 24)),
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            gradient: isFirst
                ? DevClanColors.gradientPrimary
                : const LinearGradient(
                    colors: [DevClanColors.card, DevClanColors.surfaceElevated],
                  ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            border: Border.all(
              color: isFirst ? DevClanColors.primary : DevClanColors.cardBorder,
            ),
            boxShadow: isFirst
                ? [
                    BoxShadow(
                      color: DevClanColors.primary.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: DevClanColors.primary.withOpacity(0.3),
                child: Text(
                  entry.displayName[0],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                entry.displayName.split(' ').first,
                style: TextStyle(
                  color: isFirst ? Colors.white : DevClanColors.textPrimary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${entry.xp} XP',
                style: TextStyle(
                  color: isFirst ? Colors.white70 : DevClanColors.textSecondary,
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: 4),
              Text(entry.badge, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  final LeaderboardEntry entry;
  final int index;

  const _LeaderboardRow({required this.entry, required this.index});

  @override
  Widget build(BuildContext context) {
    final isCurrentUser = entry.isCurrentUser;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: isCurrentUser
            ? LinearGradient(
                colors: [
                  DevClanColors.primary.withOpacity(0.15),
                  DevClanColors.secondary.withOpacity(0.08),
                ],
              )
            : null,
        color: isCurrentUser ? null : DevClanColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCurrentUser ? DevClanColors.primary.withOpacity(0.5) : DevClanColors.cardBorder,
        ),
      ),
      child: Row(
        children: [
          // Rank
          SizedBox(
            width: 32,
            child: Text(
              '#${entry.rank}',
              style: TextStyle(
                color: entry.rank <= 3 ? DevClanColors.warning : DevClanColors.textTertiary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          // Avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: DevClanColors.primary.withOpacity(0.3),
            child: Text(
              entry.displayName[0],
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
            ),
          ),
          const SizedBox(width: 12),

          // Name & username
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      entry.displayName,
                      style: const TextStyle(
                        color: DevClanColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (isCurrentUser) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: DevClanColors.primary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'You',
                          style: TextStyle(
                            color: DevClanColors.primary,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  '@${entry.username}',
                  style: const TextStyle(color: DevClanColors.textTertiary, fontSize: 12),
                ),
              ],
            ),
          ),

          // Badge & XP
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(entry.badge, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 2),
              Text(
                '${entry.xp} XP',
                style: const TextStyle(
                  color: DevClanColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate(delay: (index * 50).ms).fadeIn(duration: 300.ms).slideX(begin: 0.1);
  }
}
