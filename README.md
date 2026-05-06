# 🚀 DevClan — AI-Powered Social Learning Workspace

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter" />
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart" />
  <img src="https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android" />
  <img src="https://img.shields.io/badge/License-MIT-purple?style=for-the-badge" />
</p>

> **DevClan** is a premium AI-powered social learning workspace for software developers — think Discord × GitHub × Duolingo, built for the developer community.

---

## ✨ Features

| Feature | Description |
|---|---|
| 🤖 AI Mentor | ChatGPT-style coding assistant with code blocks |
| 👥 Clans | Team learning with shared sprints & chat |
| ⚡ Challenges | Daily XP-rewarding coding challenges |
| 🏆 Leaderboard | Global, regional, and friends rankings |
| 🔥 Gamification | XP, levels, streaks, badges, reputation |
| 🎯 Profile | Skills, GitHub connect, level progression |

---

## 🎨 Design System

```
Primary:    #7C3AED  (Purple)
Secondary:  #3B82F6  (Blue)
Background: #0B0F19  (Deep dark)
Card:       #141A26
Success:    #10B981
Warning:    #F59E0B
Danger:     #EF4444
```

Typography: **Sora** (Google Fonts)  
Design style: **Dark futuristic premium startup UI**

---

## 🏗️ Project Structure

```
lib/
├── core/
│   └── theme/
│       └── app_theme.dart        # Design tokens, colors, ThemeData
├── features/
│   ├── splash/                   # Animated splash screen
│   ├── onboarding/               # 3-slide onboarding
│   ├── auth/                     # Login / Signup
│   ├── vibe/                     # Choose your vibe screen
│   ├── home/                     # Dashboard with charts
│   ├── clan/                     # Clan screen (chat, tasks, members)
│   ├── challenges/               # Challenge cards
│   ├── leaderboard/              # Tabbed leaderboard
│   ├── profile/                  # User profile & settings
│   └── ai_mentor/                # AI chat interface
├── models/
│   └── app_models.dart           # All data models
├── widgets/
│   ├── common_widgets.dart       # Reusable components
│   └── main_scaffold.dart        # Bottom nav + blur effect
└── main.dart                     # App entry + GoRouter
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK ≥ 3.3.0 ([Install Flutter](https://flutter.dev/docs/get-started/install))
- Android Studio or VS Code
- Android SDK (API 21+)

### Installation

```bash
# 1. Clone the repo
git clone https://github.com/YOUR_USERNAME/devclan.git
cd devclan

# 2. Install dependencies
flutter pub get

# 3. Run on device/emulator
flutter run

# 4. Build APK (debug)
flutter build apk --debug

# 5. Build APK (release)
flutter build apk --release
```

The APK will be at: `build/app/outputs/flutter-apk/app-release.apk`

---

## 📦 Dependencies

| Package | Purpose |
|---|---|
| `flutter_riverpod` | State management |
| `go_router` | Navigation |
| `flutter_animate` | Micro-animations |
| `fl_chart` | XP progress charts |
| `google_fonts` | Sora typography |
| `shimmer` | Loading skeletons |
| `shared_preferences` | Local storage |
| `lottie` | Lottie animations |

---

## 📱 Screens

1. **Splash** — Animated logo with neon glow
2. **Onboarding** — 3 interactive slides
3. **Auth** — Google, Apple, GitHub, Email login
4. **Choose Vibe** — Lone Wolf vs Join Squad
5. **Home Dashboard** — XP chart, streak, activity feed
6. **Clan** — Team chat, sprints, voice room, members
7. **AI Mentor** — Code assistant with syntax highlighting
8. **Challenges** — XP cards with difficulty & timer
9. **Leaderboard** — Global/Pakistan/Friends/Clan tabs
10. **Profile** — Level, badges, skills, settings

---

## 🏗️ Build APK

```bash
# Debug APK (fastest, larger size)
flutter build apk --debug

# Release APK (optimized)
flutter build apk --release --target-platform android-arm64

# Split APKs by ABI (smaller per device)
flutter build apk --split-per-abi
```

---

## 🤝 Contributing

1. Fork the repo
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit: `git commit -m 'Add amazing feature'`
4. Push: `git push origin feature/amazing-feature`
5. Open a Pull Request

---

## 📄 License

MIT License — see [LICENSE](LICENSE) for details.

---

<p align="center">Built with ❤️ using Flutter • Designed for developers, by developers</p>
