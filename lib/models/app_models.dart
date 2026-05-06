// ============================================================
// USER MODEL
// ============================================================
class UserModel {
  final String id;
  final String username;
  final String displayName;
  final String email;
  final String avatarUrl;
  final int xp;
  final int level;
  final int streak;
  final int reputation;
  final String rank;
  final List<String> skills;
  final String clanId;
  final List<String> badges;

  const UserModel({
    required this.id,
    required this.username,
    required this.displayName,
    required this.email,
    required this.avatarUrl,
    required this.xp,
    required this.level,
    required this.streak,
    required this.reputation,
    required this.rank,
    required this.skills,
    required this.clanId,
    required this.badges,
  });

  factory UserModel.mock() => const UserModel(
        id: 'u1',
        username: 'alexdev',
        displayName: 'Alex Chen',
        email: 'alex@devclan.app',
        avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=alex',
        xp: 4850,
        level: 12,
        streak: 7,
        reputation: 342,
        rank: 'Code Knight',
        skills: ['Flutter', 'React', 'Python', 'AI/ML', 'Node.js'],
        clanId: 'c1',
        badges: ['🔥 Fire Starter', '⚡ Speed Coder', '🧠 Problem Solver'],
      );
}

// ============================================================
// CLAN MODEL
// ============================================================
class ClanModel {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final int memberCount;
  final int totalXp;
  final double progressPercent;
  final List<String> memberAvatars;
  final String currentSprint;

  const ClanModel({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.memberCount,
    required this.totalXp,
    required this.progressPercent,
    required this.memberAvatars,
    required this.currentSprint,
  });

  static ClanModel mock() => const ClanModel(
        id: 'c1',
        name: 'React Warriors',
        emoji: '⚛️',
        description: 'Elite React & Flutter developers building the future.',
        memberCount: 12,
        totalXp: 48200,
        progressPercent: 0.73,
        memberAvatars: [
          'https://api.dicebear.com/8.x/avataaars/svg?seed=alex',
          'https://api.dicebear.com/8.x/avataaars/svg?seed=mia',
          'https://api.dicebear.com/8.x/avataaars/svg?seed=kai',
          'https://api.dicebear.com/8.x/avataaars/svg?seed=sam',
        ],
        currentSprint: 'Build a full-stack dashboard in 48 hours',
      );
}

// ============================================================
// CHALLENGE MODEL
// ============================================================
class ChallengeModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String difficulty;
  final int xpReward;
  final int timeMinutes;
  final int participants;
  final bool isActive;
  final String emoji;

  const ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.difficulty,
    required this.xpReward,
    required this.timeMinutes,
    required this.participants,
    required this.isActive,
    required this.emoji,
  });

  static List<ChallengeModel> mockList() => const [
        ChallengeModel(
          id: 'ch1',
          title: 'Daily HTML Challenge',
          description: 'Build a responsive pricing card from scratch.',
          category: 'HTML/CSS',
          difficulty: 'Easy',
          xpReward: 150,
          timeMinutes: 30,
          participants: 248,
          isActive: true,
          emoji: '🌐',
        ),
        ChallengeModel(
          id: 'ch2',
          title: 'JS Bug Fix Challenge',
          description: 'Find & fix 5 bugs in a React component.',
          category: 'JavaScript',
          difficulty: 'Medium',
          xpReward: 300,
          timeMinutes: 45,
          participants: 187,
          isActive: true,
          emoji: '🐛',
        ),
        ChallengeModel(
          id: 'ch3',
          title: 'Flutter UI Challenge',
          description: 'Replicate a Dribbble shot in Flutter.',
          category: 'Flutter',
          difficulty: 'Hard',
          xpReward: 500,
          timeMinutes: 90,
          participants: 94,
          isActive: true,
          emoji: '🎨',
        ),
        ChallengeModel(
          id: 'ch4',
          title: 'Python Logic Puzzle',
          description: 'Solve 3 algorithmic challenges under 20 min.',
          category: 'Python',
          difficulty: 'Hard',
          xpReward: 450,
          timeMinutes: 20,
          participants: 312,
          isActive: false,
          emoji: '🐍',
        ),
      ];
}

// ============================================================
// LEADERBOARD MODEL
// ============================================================
class LeaderboardEntry {
  final int rank;
  final String username;
  final String displayName;
  final String avatarUrl;
  final int xp;
  final String badge;
  final bool isCurrentUser;

  const LeaderboardEntry({
    required this.rank,
    required this.username,
    required this.displayName,
    required this.avatarUrl,
    required this.xp,
    required this.badge,
    this.isCurrentUser = false,
  });

  static List<LeaderboardEntry> mockGlobal() => const [
        LeaderboardEntry(rank: 1, username: 'hina_dev', displayName: 'Hina Shah', avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=hina', xp: 12450, badge: '👑'),
        LeaderboardEntry(rank: 2, username: 'omar_codes', displayName: 'Omar Farooq', avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=omar', xp: 11200, badge: '🥈'),
        LeaderboardEntry(rank: 3, username: 'zara_flutter', displayName: 'Zara Khan', avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=zara', xp: 9800, badge: '🥉'),
        LeaderboardEntry(rank: 4, username: 'alexdev', displayName: 'Alex Chen', avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=alex', xp: 4850, badge: '⚡', isCurrentUser: true),
        LeaderboardEntry(rank: 5, username: 'mia_react', displayName: 'Mia Santos', avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=mia', xp: 4200, badge: '🔥'),
        LeaderboardEntry(rank: 6, username: 'kai_node', displayName: 'Kai Nakamura', avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=kai', xp: 3900, badge: '💎'),
        LeaderboardEntry(rank: 7, username: 'sara_py', displayName: 'Sara Malik', avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=sara', xp: 3400, badge: '🚀'),
        LeaderboardEntry(rank: 8, username: 'dev_raza', displayName: 'Hassan Raza', avatarUrl: 'https://api.dicebear.com/8.x/avataaars/svg?seed=raza', xp: 3100, badge: '🎯'),
      ];
}

// ============================================================
// CHAT MESSAGE MODEL
// ============================================================
class ChatMessage {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final bool hasCode;
  final String? codeSnippet;
  final String? language;

  const ChatMessage({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
    this.hasCode = false,
    this.codeSnippet,
    this.language,
  });
}
