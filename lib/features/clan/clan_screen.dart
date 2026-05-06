import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../models/app_models.dart';
import '../../widgets/common_widgets.dart';

class ClanScreen extends StatefulWidget {
  const ClanScreen({super.key});

  @override
  State<ClanScreen> createState() => _ClanScreenState();
}

class _ClanScreenState extends State<ClanScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  final _messages = [
    ('mia_react', 'Just finished the challenge! 🎉', '2m ago', '🎨'),
    ('kai_node', 'Anyone want to pair program on the sprint?', '8m ago', '💻'),
    ('zara_flutter', 'Check out my PR - added dark mode!', '15m ago', '🌙'),
    ('sara_py', 'Great work team. We\'re at 73% progress!', '22m ago', '🚀'),
    ('omar_codes', 'I\'ll tackle the API integration today', '1h ago', '⚡'),
  ];

  @override
  Widget build(BuildContext context) {
    final clan = ClanModel.mock();

    return Scaffold(
      backgroundColor: DevClanColors.background,
      body: Column(
        children: [
          _buildHeader(clan),
          _buildTabs(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildOverview(clan),
                _buildChat(),
                _buildMembers(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(ClanModel clan) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F1325), Color(0xFF0B0F19)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: DevClanColors.gradientPrimary,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: DevClanColors.primary.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(clan.emoji, style: const TextStyle(fontSize: 28)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      clan.name,
                      style: const TextStyle(
                        color: DevClanColors.textPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        AvatarStack(avatarUrls: clan.memberAvatars),
                        const SizedBox(width: 8),
                        Text(
                          '${clan.memberCount} members',
                          style: const TextStyle(
                            color: DevClanColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Invite button
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: DevClanColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: DevClanColors.primary.withOpacity(0.4)),
                ),
                child: const Text(
                  '+ Invite',
                  style: TextStyle(
                    color: DevClanColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Clan progress
          GlassCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Sprint Progress',
                      style: TextStyle(
                        color: DevClanColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      '${(clan.progressPercent * 100).toInt()}%',
                      style: const TextStyle(
                        color: DevClanColors.success,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                AnimatedProgressBar(
                  value: clan.progressPercent,
                  height: 10,
                  gradient: DevClanColors.gradientSuccess,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('🏗️', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        clan.currentSprint,
                        style: const TextStyle(
                          color: DevClanColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Text(
                      '${clan.totalXp} XP',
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
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  Widget _buildTabs() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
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
        tabs: const [
          Tab(text: 'Overview'),
          Tab(text: 'Chat'),
          Tab(text: 'Members'),
        ],
      ),
    );
  }

  Widget _buildOverview(ClanModel clan) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      child: Column(
        children: [
          // Voice room placeholder
          GlassCard(
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: DevClanColors.success.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Center(
                    child: Text('🎙️', style: TextStyle(fontSize: 22)),
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Voice Room',
                        style: TextStyle(
                          color: DevClanColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '3 members active • Join voice',
                        style: TextStyle(
                          color: DevClanColors.success,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: DevClanColors.gradientSuccess,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Join',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Shared tasks
          const SectionHeader(title: 'Shared Tasks'),
          const SizedBox(height: 14),
          ...[
            ('Set up project repo', true, 'zara_flutter'),
            ('Design system & components', true, 'mia_react'),
            ('API integration', false, 'omar_codes'),
            ('Dashboard UI', false, 'alexdev'),
            ('Testing & QA', false, 'Unassigned'),
          ].asMap().entries.map((entry) {
            final task = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Icon(
                      task.$2
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: task.$2 ? DevClanColors.success : DevClanColors.textTertiary,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        task.$1,
                        style: TextStyle(
                          color: task.$2
                              ? DevClanColors.textTertiary
                              : DevClanColors.textPrimary,
                          fontSize: 14,
                          decoration: task.$2 ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: DevClanColors.surface,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: DevClanColors.cardBorder),
                      ),
                      child: Text(
                        task.$3,
                        style: const TextStyle(
                          color: DevClanColors.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildChat() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _messages.length,
            itemBuilder: (context, i) {
              final msg = _messages[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: DevClanColors.primary.withOpacity(0.3),
                      child: Text(
                        msg.$4,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                msg.$1,
                                style: const TextStyle(
                                  color: DevClanColors.primary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                msg.$3,
                                style: const TextStyle(
                                  color: DevClanColors.textTertiary,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            msg.$2,
                            style: const TextStyle(
                              color: DevClanColors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate(delay: (i * 50).ms).fadeIn(duration: 300.ms);
            },
          ),
        ),

        // Chat input
        Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
          decoration: const BoxDecoration(
            color: DevClanColors.surface,
            border: Border(top: BorderSide(color: DevClanColors.cardBorder)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  style: const TextStyle(color: DevClanColors.textPrimary),
                  decoration: const InputDecoration(
                    hintText: 'Message React Warriors...',
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: DevClanColors.gradientPrimary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMembers() {
    final members = [
      ('Alex Chen', 'alexdev', '⚡', 4850, 'Code Knight', true),
      ('Mia Santos', 'mia_react', '🔥', 4200, 'Bug Hunter', false),
      ('Kai Nakamura', 'kai_node', '💎', 3900, 'API Master', false),
      ('Zara Khan', 'zara_flutter', '🥉', 9800, 'UI Legend', false),
      ('Omar Farooq', 'omar_codes', '🥈', 11200, 'Full Stack', false),
      ('Sara Malik', 'sara_py', '🚀', 3400, 'Data Wizard', false),
    ];

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
      itemCount: members.length,
      itemBuilder: (context, i) {
        final m = members[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: GlassCard(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: DevClanColors.primary.withOpacity(0.3),
                  child: Text(
                    m.$1[0],
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            m.$1,
                            style: const TextStyle(
                              color: DevClanColors.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (m.$6) ...[
                            const SizedBox(width: 6),
                            const Text('(You)', style: TextStyle(color: DevClanColors.primary, fontSize: 12)),
                          ],
                        ],
                      ),
                      Text(
                        m.$5,
                        style: const TextStyle(color: DevClanColors.textSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(m.$3, style: const TextStyle(fontSize: 18)),
                    Text(
                      '${m.$4} XP',
                      style: const TextStyle(
                        color: DevClanColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ).animate(delay: (i * 50).ms).fadeIn(duration: 300.ms),
        );
      },
    );
  }
}
