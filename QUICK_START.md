# Quick Start Guide - Assessment Master App

## Installation & Setup

### Step 1: Get Flutter Dependencies
```bash
cd C:\Users\gild\Mobile_project\jeu_logique_mfp
flutter pub get
```

### Step 2: Run the App
```bash
flutter run
```

### Step 3: Select Your Device
- For Android: Connected Android device or emulator
- For iOS: Connected iOS device or simulator
- For Web: Chrome or any web browser

## 📱 App Flow

```
┌─────────────┐
│ Home Screen │  Welcome screen with stats and options
└──────┬──────┘
       │
       ├─→ [Start New Quiz] → Quiz Screen → Results Dialog
       │
       └─→ [View Performance] → Results Screen
                                ├─ Overview Tab
                                ├─ Topics Tab
                                └─ History Tab
```

## 🎨 Visual Highlights

### Color Scheme
- **Orange** (#FF9800): Primary actions & highlights
- **Green** (#4CAF50): Secondary actions & success states
- **Dark Green** (#1B5E20): Text & headers
- **Gradients**: Smooth orange-to-green transitions

### Animations
- Page transitions (Fade, Slide, Scale)
- Button press feedback (Scale down)
- Staggered content loading
- Smooth progress animations

## 📊 Sample Data Included

### Topics (4 total)
1. **Mathematics** 🔢 - Calculation and number problems
2. **Logic** 🧠 - Logical reasoning and patterns
3. **Problem Solving** 💡 - Complex scenarios
4. **Reasoning** 📚 - Pattern recognition

### Questions (8 total)
- 2 per topic
- Multiple choice (4 options each)
- Sample attempts with historical data

## 🎯 Key Features Demo

### 1. Home Screen
- Shows user statistics
- Recent attempt cards with scores
- Two action buttons (Quiz & Performance)

### 2. Quiz Screen
- Progress bar indicating completion
- Question counter
- Animated option selection
- Previous/Next navigation
- Smooth question transitions

### 3. Results Dashboard
- **Overview**: Overall performance metrics
- **Topics**: Individual topic breakdown with progress
- **History**: All previous quiz attempts
- Achievement messages based on score

## 🔧 File Structure

```
lib/
├── main.dart                 # App initialization (27 lines)
├── models/
│   └── models.dart          # Data models (250+ lines)
├── screens/
│   ├── home_screen.dart     # Home page (450+ lines)
│   ├── quiz_screen.dart     # Quiz gameplay (350+ lines)
│   └── results_screen.dart  # Performance dashboard (600+ lines)
└── widgets/
    └── animated_button.dart # Reusable button (60+ lines)
```

## 🚀 Test the App

### Scenario 1: Start a Quiz
1. Tap "Start New Quiz" button
2. Answer 8 questions (2 per topic)
3. View score after completion
4. Return to home screen

### Scenario 2: View Performance
1. Tap "View Performance" button
2. Switch between tabs:
   - Overview: See stats and areas to improve
   - Topics: See individual topic performance
   - History: See all past attempts
3. Note that topics with < 70% are highlighted in orange

### Scenario 3: Try Different Selections
- Select wrong answers to see how performance changes
- Notice color coding (Green for good, Orange for needs work)

## 💡 Pro Tips

1. **Smooth Animations**: App uses Material 3 design
2. **Responsive Design**: Works on all phone sizes
3. **Color Coded Feedback**: Orange for action, Green for success
4. **Easy Navigation**: Back button on every screen

## 🎓 Educational Value

Students can:
- ✅ Identify strengths and weaknesses
- ✅ Track progress over multiple attempts
- ✅ Focus on topics that need improvement
- ✅ See patterns in their learning

## 📈 Performance Metrics Explained

- **Overall Score**: Average of all quiz attempts
- **Best Score**: Highest score achieved
- **Total Attempts**: Number of quizzes completed
- **Topic Mastery**: Individual performance per topic
- **Topics to Improve**: Areas below 70% threshold

## 🎬 Animation Showcase

Watch for these smooth animations:
1. **Page entry**: Fade and scale transitions
2. **Question display**: Slide animation from right
3. **Option selection**: Color change and check mark
4. **Progress updates**: Real-time progress bar
5. **Card animations**: Staggered appearance on lists

## ⚙️ Customization Tips

### Change Colors
Edit `main.dart`:
```dart
seedColor: const Color(0xFFYourColor),
```

### Add Questions
Edit `_initializeSampleData()` in `home_screen.dart`

### Modify Topics
Add new topics in the same function with unique IDs

## 🔐 Data Persistence

Currently uses in-memory storage. For production:
1. Add SQLite (`sqflite` package) for local storage
2. Add Firebase for cloud sync
3. Add user authentication

## 📞 Troubleshooting

**Animations too slow?**
- Run in release mode: `flutter run --release`

**Build errors?**
- Run `flutter clean && flutter pub get`

**Missing dependencies?**
- Update Flutter: `flutter upgrade`

---

**Ready to go!** 🚀 Run `flutter run` to see Assessment Master in action!
