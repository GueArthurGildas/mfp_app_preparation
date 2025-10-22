# Assessment Master - Architecture & Structure

## 🏗️ Application Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    MyApp (main.dart)                        │
│              Theme Configuration & Navigation              │
│              Orange-Green ColorScheme                      │
└─────────────────────────────────────────────────────────────┘
                            │
                            ↓
┌─────────────────────────────────────────────────────────────┐
│                   HomeScreen                                │
│  ┌─────────────────────────────────────────────────────┐  │
│  │ User Greeting & Statistics                           │  │
│  │ - Total Attempts                                      │  │
│  │ - Average Score                                       │  │
│  └─────────────────────────────────────────────────────┘  │
│  ┌─────────────────────────────────────────────────────┐  │
│  │ Action Buttons                                        │  │
│  │ - Start New Quiz → QuizScreen                        │  │
│  │ - View Performance → ResultsScreen                   │  │
│  └─────────────────────────────────────────────────────┘  │
│  ┌─────────────────────────────────────────────────────┐  │
│  │ Recent Attempts Display                              │  │
│  │ - Score, Date, Status                                │  │
│  └─────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
         │                                    │
         ↓                                    ↓
   ┌──────────────┐                   ┌────────────────┐
   │  QuizScreen  │                   │ ResultsScreen  │
   │              │                   │                │
   │ - Questions  │                   │ - Overview Tab │
   │ - Options    │                   │ - Topics Tab   │
   │ - Progress   │                   │ - History Tab  │
   │ - Navigation │                   │                │
   └──────────────┘                   └────────────────┘
         │                                    │
         └────────────────┬────────────────┘
                          │
                    Result Dialog
                    Score Display
```

---

## 📦 Module Structure

### 1. **main.dart** - Application Entry
```
main.dart
├── runApp(MyApp)
├── MyApp StatelessWidget
│   ├── MaterialApp configuration
│   ├── ThemeData (Orange-Green)
│   ├── ColorScheme.fromSeed
│   └── HomeScreen initial route
└── Theme colors defined globally
```

### 2. **models/models.dart** - Data Layer
```
models.dart
├── Topic
│   ├── id: String
│   ├── name: String
│   ├── icon: String
│   └── color: Color
│
├── Question
│   ├── id: String
│   ├── topicId: String
│   ├── text: String
│   ├── options: List<String>
│   └── correctAnswer: int
│
├── Answer
│   ├── questionId: String
│   ├── selectedAnswer: int
│   └── isCorrect: bool
│
├── QuizAttempt
│   ├── id: String
│   ├── date: DateTime
│   ├── answers: List<Answer>
│   ├── totalQuestions: int
│   ├── getTopicPerformance()
│   └── percentageScore property
│
├── TopicPerformance
│   ├── topicId: String
│   ├── total: int
│   ├── correct: int
│   ├── score property
│   └── needsImprovement property
│
└── UserProfile
    ├── name: String
    ├── attempts: List<QuizAttempt>
    ├── questions: List<Question>
    ├── averageScore property
    ├── getTopicMastery()
    └── getTopicsToImprove()
```

### 3. **screens/home_screen.dart** - Home Screen
```
HomeScreen (StatefulWidget)
├── _HomeScreenState
│   ├── _animationController: AnimationController
│   ├── _userProfile: UserProfile
│   ├── initState()
│   │   ├── Create animations
│   │   └── Initialize sample data
│   │
│   ├── _initializeSampleData(): UserProfile
│   │   ├── Create 4 topics
│   │   ├── Create 8 questions
│   │   └── Create 2 sample attempts
│   │
│   ├── _buildStatsSection()
│   │   └── Display performance cards
│   │
│   ├── _buildActionButtons()
│   │   ├── Start Quiz button
│   │   └── View Performance button
│   │
│   ├── _buildRecentAttemptsSection()
│   │   └── List of recent attempts
│   │
│   └── _formatDate(): String
│       └── Format attempt dates
│
└── _StatCard (StatelessWidget)
    └── Display individual stat
```

### 4. **screens/quiz_screen.dart** - Quiz Screen
```
QuizScreen (StatefulWidget)
├── Properties
│   ├── questions: List<Question>
│   └── onComplete callback
│
├── _QuizScreenState
│   ├── _animationController: AnimationController
│   ├── _currentQuestionIndex: int
│   ├── _selectedAnswers: List<int?>
│   ├── _answers: List<Answer>
│   │
│   ├── _goToNextQuestion()
│   │   ├── Validate selection
│   │   ├── Record answer
│   │   └── Animate transition
│   │
│   ├── _goToPreviousQuestion()
│   │   ├── Navigate back
│   │   └── Animate transition
│   │
│   ├── _completeQuiz()
│   │   ├── Collect all answers
│   │   └── Call onComplete callback
│   │
│   ├── build()
│   │   ├── Progress bar
│   │   ├── Question display
│   │   ├── Option cards
│   │   └── Navigation buttons
│   │
│   └── [UI Components]
│       ├── Header with progress
│       ├── Question card
│       ├── Option cards (4x)
│       └── Navigation buttons
│
└── _OptionCard (StatelessWidget)
    ├── Text display
    ├── Selection indicator
    ├── Check mark animation
    └── Color feedback
```

### 5. **screens/results_screen.dart** - Results Screen
```
ResultsScreen (StatefulWidget)
├── Properties
│   └── userProfile: UserProfile
│
├── _ResultsScreenState
│   ├── _animationController: AnimationController
│   ├── _selectedTab: int (0-2)
│   │
│   ├── _buildTabContent()
│   │   ├── Tab 0: Overview
│   │   ├── Tab 1: Topics
│   │   └── Tab 2: History
│   │
│   ├── _buildOverviewTab()
│   │   ├── Overall score card
│   │   ├── Stats grid
│   │   └── Topics to improve
│   │
│   ├── _buildTopicsTab()
│   │   └── List of all topics with scores
│   │
│   ├── _buildHistoryTab()
│   │   └── List of all attempts
│   │
│   ├── _buildImprovementList()
│   │   └── Generate improvement cards
│   │
│   ├── _buildScoreIndicator()
│   │   ├── Progress bar
│   │   └── Achievement message
│   │
│   └── _getScoreMessage(): String
│       └── Return message for score level
│
├── _TabButton (StatelessWidget)
│   └── Tab navigation button
│
├── _StatBox (StatelessWidget)
│   └── Display single stat
│
├── _TopicCard (StatelessWidget)
│   ├── Topic name
│   ├── Progress bar
│   ├── Score percentage
│   └── Utility methods
│
├── _TopicImprovementCard (StatelessWidget)
│   ├── Topic info
│   ├── Current vs target score
│   ├── Progress bar
│   └── Gap indicator
│
└── _AttemptCard (StatelessWidget)
    ├── Score badge
    ├── Attempt info
    ├── Date formatting
    └── Status indicator
```

### 6. **widgets/animated_button.dart** - Reusable Button
```
AnimatedButton (StatefulWidget)
├── Properties
│   ├── onPressed: VoidCallback
│   ├── label: String
│   ├── icon: String
│   └── isPrimary: bool
│
├── _AnimatedButtonState
│   ├── _animationController: AnimationController
│   ├── _scaleAnimation: Animation<double>
│   │
│   ├── _onTapDown()
│   │   └── Start scale animation
│   │
│   ├── _onTapUp()
│   │   ├── Reverse animation
│   │   └── Trigger callback
│   │
│   ├── _onTapCancel()
│   │   └── Reverse animation
│   │
│   └── build()
│       ├── GestureDetector
│       ├── ScaleTransition
│       └── Gradient container
│
└── Visual Effects
    ├── Scale: 1.0 → 0.95
    ├── Gradient (Orange-Green)
    ├── Shadow
    └── Smooth animation
```

---

## 🔄 Data Flow Diagram

```
┌──────────────────────────────────────────────────────────────┐
│                    User Interaction                          │
└──────────────────────────────────────────────────────────────┘
                            │
                            ↓
        ┌───────────────────┴───────────────────┐
        │                                       │
        ↓                                       ↓
   ┌─────────┐                          ┌──────────────┐
   │ Quiz    │                          │ Performance  │
   │ Screen  │                          │ Screen       │
   └────┬────┘                          └──────┬───────┘
        │                                       │
        ├─ Select Answer                        ├─ View Statistics
        │  Record Answer                        │  Display History
        │  Update Progress                      │  Show Topics
        │                                       │
        └───────────────┬───────────────────────┘
                        │
                        ↓
        ┌───────────────────────────────┐
        │    UserProfile (State)         │
        │                               │
        │ - attempts[]                  │
        │ - questions[]                 │
        │ - calculations methods        │
        └───────────────┬───────────────┘
                        │
            ┌───────────┼───────────┐
            │           │           │
            ↓           ↓           ↓
        ┌──────┐   ┌──────┐   ┌──────────┐
        │Attempt│  │Topic │  │Question  │
        │       │  │Perf  │  │          │
        └──────┘   └──────┘   └──────────┘
            │           │           │
            └───────────┼───────────┘
                        │
                        ↓
            ┌───────────────────────┐
            │  Display Updates      │
            │  - Scores             │
            │  - Progress Bars      │
            │  - Indicators         │
            │  - Messages           │
            └───────────────────────┘
```

---

## 🎬 Animation System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│            AnimationController (vsync: this)                │
│                Duration: 1200ms                             │
└─────────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        │                   │                   │
        ↓                   ↓                   ↓
   ┌─────────┐        ┌──────────┐        ┌──────────┐
   │ Slide   │        │ Scale    │        │ Fade     │
   │Transition       │Transition│        │Transition│
   └────┬────┘        └──────┬───┘        └──────┬───┘
        │                   │                   │
        ├─ Interval:       ├─ Interval:       ├─ Interval:
        │  0-300ms         │  200-700ms       │  400-1000ms
        │                   │                   │
        ├─ Curve:         ├─ Curve:         ├─ Curve:
        │ EaseOut         │ ElasticOut      │ EaseIn
        │                  │                   │
        └─────────────────┬┴───────────────────┘
                          │
                ┌─────────┴──────────┐
                │                   │
                ↓                   ↓
        ┌───────────────┐   ┌───────────────┐
        │ SlideTransition   FadeTransition  │
        │ ScaleTransition   (and combos)    │
        └───────────────┘   └───────────────┘
                │                   │
                └─────────┬─────────┘
                          │
                    ┌─────↓──────┐
                    │ Visual UI  │
                    │ Updates    │
                    └────────────┘
```

---

## 🗂️ File Organization

```
jeu_logique_mfp/
│
├── lib/
│   ├── main.dart                          (27 lines)
│   │
│   ├── models/
│   │   └── models.dart                    (250+ lines)
│   │
│   ├── screens/
│   │   ├── home_screen.dart               (450+ lines)
│   │   ├── quiz_screen.dart               (350+ lines)
│   │   └── results_screen.dart            (600+ lines)
│   │
│   └── widgets/
│       └── animated_button.dart           (60+ lines)
│
├── QUICK_START.md                         (Quick setup guide)
├── ASSESSMENT_APP_GUIDE.md                (Feature guide)
├── FEATURES_SHOWCASE.md                   (Design showcase)
├── PROJECT_SUMMARY.md                     (Overview)
└── ARCHITECTURE.md                        (This file)
```

---

## 🔌 Component Relationships

```
main.dart
    │
    └── MyApp
        └── HomeScreen
            ├── _StatCard (reusable)
            ├── AnimatedButton (reusable)
            │
            ├── → QuizScreen
            │   ├── _OptionCard (custom)
            │   └── Animations
            │
            └── → ResultsScreen
                ├── _TabButton (custom)
                ├── _StatBox (custom)
                ├── _TopicCard (custom)
                ├── _TopicImprovementCard (custom)
                ├── _AttemptCard (custom)
                └── Animations
```

---

## 📡 State Management Flow

```
┌───────────────────────────────────────┐
│         HomeScreen State              │
│                                       │
│  - _userProfile: UserProfile          │
│  - _animationController               │
└───────────────────────────────────────┘
        ↓                    ↓
   ┌─────────┐        ┌──────────────┐
   │QuizScreen       │ResultsScreen │
   │                 │              │
   │ Local State:    │Local State:  │
   │-Index           │-SelectedTab  │
   │-Answers         │-Animations   │
   │-Animations      │              │
   └────┬────┘       └──────┬───────┘
        │                   │
        └───────┬───────────┘
                │
        ┌───────↓──────────┐
        │ Callback Function │
        │ onComplete/etc    │
        └──────────────────┘
```

---

## 🎯 Widget Hierarchy

```
MaterialApp
├── Theme (Orange-Green)
└── Scaffold (HomeScreen)
    ├── AppBar (with animation)
    ├── Body
    │   ├── Container (gradient bg)
    │   ├── SafeArea
    │   └── SingleChildScrollView
    │       └── Column
    │           ├── SlideTransition (title)
    │           ├── ScaleTransition (stats)
    │           ├── FadeTransition (buttons)
    │           └── SlideTransition (history)
    │
    └── Dialogs/Transitions
        ├── AlertDialog (results)
        ├── PageRoute (quiz)
        └── PageRoute (results)
```

---

## 🚀 Performance Optimizations

1. **Lazy Loading**: SingleChildScrollView for long lists
2. **Efficient Animations**: CurvedAnimation for smooth transitions
3. **State Separation**: Each screen manages own state
4. **Widget Reusability**: AnimatedButton used multiple times
5. **Conditional Building**: Only build visible content
6. **List Efficiency**: Use .map() and spread operators

---

## 🔐 Data Security Notes

### Current Implementation
- Data stored in memory
- No persistent storage
- No backend synchronization
- Single-device usage

### For Production
- Add SQLite for local persistence
- Add Firebase for cloud sync
- Add user authentication
- Implement data encryption
- Add access controls

---

**Architecture designed for:**
✅ Scalability
✅ Maintainability
✅ Extensibility
✅ Performance
✅ User Experience
