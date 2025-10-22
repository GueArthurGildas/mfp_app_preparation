# Assessment Master - Professional Quiz & Performance App

A beautiful, professionally animated Flutter application for assessing and tracking learning progress across multiple topics with orange and green color scheme.

## 🎯 Features

### 1. **Home Screen**
- Welcome greeting with user name
- Performance statistics (Total Attempts, Average Score)
- Quick action buttons to start a quiz or view performance
- Recent attempts history with scores and dates
- Beautiful gradient background with smooth animations

### 2. **Quiz Screen**
- Multiple-choice questions with animated transitions
- Progress bar showing quiz completion percentage
- Real-time question counter (e.g., "Question 3/8")
- Animated option cards with selection feedback
- Previous/Next navigation with validation
- Smooth slide transitions between questions
- Color-coded UI (Orange primary, Green secondary)

### 3. **Performance Dashboard**
- **Overview Tab**
  - Overall average score displayed prominently
  - Total attempts and best score statistics
  - Topics requiring improvement with visual indicators
  - Achievement messages based on performance level

- **Topics Tab**
  - Individual topic performance breakdown
  - Progress bars for each topic
  - Color-coded scores (Green for 70%+, Orange/Amber for below 70%)
  - Topic icons for quick visual identification

- **History Tab**
  - Chronological list of all quiz attempts
  - Score, date, and number of correct answers
  - Visual indicators for performance level
  - Formatted date display (e.g., "2 days ago")

### 4. **Data Models**
- **Topic**: Subject area (Math, Logic, Problem Solving, Reasoning)
- **Question**: Quiz questions with multiple-choice options
- **QuizAttempt**: Complete quiz session with answers
- **Answer**: Individual answer tracking
- **TopicPerformance**: Performance metrics per topic
- **UserProfile**: User data and performance history

## 🎨 Design System

### Color Palette
- **Primary Orange**: `#FF9800` - Main action color
- **Primary Green**: `#4CAF50` - Secondary action color
- **Dark Green**: `#1B5E20` - Text and headers
- **Accent Amber**: `#FFC107` - Improvement indicators
- **Light Green**: `#66BB6A` - Supporting elements
- **White & Gradients**: Clean, modern look

### Animation Framework
- **Page Transitions**: Fade, Scale, Slide animations
- **Widget Transitions**: Staggered animations for visual hierarchy
- **Button Feedback**: Scale animations on press
- **Progress Indicators**: Smooth linear animations
- **Content Loading**: Sequential fade-in for sections

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── models.dart             # All data models
├── screens/
│   ├── home_screen.dart        # Home page with stats
│   ├── quiz_screen.dart        # Quiz gameplay
│   └── results_screen.dart     # Performance dashboard
└── widgets/
    └── animated_button.dart    # Reusable button widget
```

## 🚀 Getting Started

### 1. Run the App
```bash
cd jeu_logique_mfp
flutter pub get
flutter run
```

### 2. Sample Data
The app comes pre-loaded with:
- **4 Topics**: Mathematics, Logic, Problem Solving, Reasoning
- **8 Sample Questions**: 2 per topic
- **2 Sample Attempts**: With historical data

## 🎓 How to Use

### Starting a Quiz
1. Tap "Start New Quiz" on the home screen
2. Read each question carefully
3. Select your answer by tapping an option
4. Use Previous/Next buttons to navigate
5. Tap "Finish" on the last question
6. View your results

### Tracking Performance
1. Tap "View Performance" to see the dashboard
2. Switch between tabs:
   - **Overview**: General stats and improvement suggestions
   - **Topics**: Detailed performance by topic
   - **History**: All previous attempts
3. Identify topics that need improvement (< 70%)

### Understanding Your Scores
- **90%+**: Outstanding! 🌟
- **80-89%**: Excellent! ⭐
- **70-79%**: Good! 👍
- **60-69%**: Fair! 📚
- **Below 60%**: Keep practicing! 💪

## 🔧 Customization

### Adding New Topics
Edit `_initializeSampleData()` in `home_screen.dart`:
```dart
Topic(
  id: 'your_topic_id',
  name: 'Topic Name',
  icon: '🎯',  // Emoji icon
  color: const Color(0xFFYourColor),
),
```

### Adding New Questions
Add to the `questions` list:
```dart
Question(
  id: 'unique_id',
  topicId: 'topic_id',
  text: 'Your question text?',
  options: ['Option A', 'Option B', 'Option C', 'Option D'],
  correctAnswer: 1,  // Index of correct option (0-3)
),
```

### Modifying Theme Colors
Edit the `seedColor` in `main.dart`:
```dart
seedColor: const Color(0xFFYourColor),
```

## 📊 Key Calculations

### Performance Metrics
- **Quiz Score**: `(Correct Answers / Total Questions) × 100`
- **Average Score**: Sum of all quiz scores / Number of attempts
- **Topic Mastery**: Average score for specific topic across attempts
- **Improvement Gap**: `70% - Current Topic Score`

### Mastery Level
- **Mastered**: Score ≥ 70% (Green indicator)
- **Needs Improvement**: Score < 70% (Orange indicator)

## 🎬 Animation Details

### Home Screen
1. Title slides in from left (0-300ms)
2. Stats cards scale in with bounce effect (200-700ms)
3. Buttons fade in (400-1000ms)
4. Recent attempts slide in from right (600-1000ms)

### Quiz Screen
1. Questions slide in from right (600ms)
2. Option cards scale up on selection (300ms)
3. Progress bar animates smoothly (inline)

### Results Screen
1. Overall score card scales in with bounce (0-500ms)
2. Stats boxes slide in from sides (200-700ms)
3. Topic cards slide in sequentially (200-800ms)
4. History items appear in staggered fade (200-1000ms)

## 🎯 Future Enhancements

Potential additions to make the app even better:
- Time limit per question
- Difficulty levels (Easy, Medium, Hard)
- Detailed answer explanations
- Leaderboard system
- Topic-specific practice sessions
- Export performance reports
- Gamification (badges, achievements)
- Dark mode support
- Multiple language support

## 📱 Device Support

- **iOS**: iOS 11.0+
- **Android**: Android 5.0+
- **Screen Sizes**: Fully responsive (phones and tablets)

## 💡 Tips for Best Experience

1. **Mobile Optimized**: App is designed for mobile screens
2. **Smooth Animations**: Disable animations on low-end devices if needed
3. **Data Persistence**: Consider adding local storage (SQLite) for real data
4. **Backend Integration**: Connect to Firebase or your API for cloud sync
5. **User Authentication**: Add login system for user profiles

## 📞 Support

For questions or suggestions about the Assessment Master app, refer to the code comments and structure. Each screen and widget includes clear documentation.

---

**Built with Flutter** ❤️
**Color Scheme**: Orange 🟠 & Green 🟢
**Animation Framework**: Flutter's Implicit and Explicit Animations
**Version**: 1.0.0
