# ⚡ Quick Code Reference - Find Exactly What You Need

A quick guide to finding code sections and understanding what they do.

---

## 📂 **File Location Quick Guide**

### **Where to Find What?**

| What You Want | File | What It Does |
|--------------|------|-------------|
| **Start the app** | `main.dart` | Initializes app, sets theme colors |
| **Welcome screen** | `home_screen.dart` | Shows stats, welcome message, buttons |
| **Quiz gameplay** | `quiz_screen.dart` | Displays questions, records answers |
| **Results & grades** | `results_screen.dart` | Shows performance, topics, history |
| **Clickable buttons** | `animated_button.dart` | Creates buttons with animations |
| **Decorative elements** | `decorative_header.dart` | Creates beautiful UI cards |
| **All data models** | `models.dart` | Defines all data structures |

---

## 🎯 **Find Code By Function**

### **"How do I show the welcome message?"**
📍 File: `home_screen.dart`, Lines: 199-208

```dart
Text(
  'Bienvenue, ${_userProfile.name}! 👋',  // Welcome message
  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
    fontWeight: FontWeight.bold,
    color: const Color(0xFFFF9800),  // Orange color
  ),
),
```

---

### **"How do I start a quiz?"**
📍 File: `home_screen.dart`, Lines: 305-329

```dart
AnimatedButton(
  onPressed: () {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            QuizScreen(  // Navigate to quiz screen
          questions: _userProfile.questions,
          onComplete: (answers) {
            _showResults(context, answers);
          },
        ),
      ),
    );
  },
  label: 'Commencer un Quiz',  // "Start Quiz" in French
  icon: '▶️',
  isPrimary: true,
),
```

---

### **"How do I record an answer?"**
📍 File: `quiz_screen.dart`, Lines: 69-92

```dart
void _recordCurrentAnswer() {
  final question = widget.questions[_currentQuestionIndex];
  final selectedAnswer = _selectedAnswers[_currentQuestionIndex];

  if (selectedAnswer != null) {
    final isCorrect = selectedAnswer == question.correctAnswer;

    // Save the answer
    _answers.add(Answer(
      questionId: question.id,
      selectedAnswer: selectedAnswer,
      isCorrect: isCorrect,  // true if answer matches correct one
    ));
  }
}
```

---

### **"How do I calculate the score?"**
📍 File: `models.dart`, Lines: 44-47

```dart
int get percentageScore {
  // Correct answers divided by total, times 100
  return ((correctAnswers / totalQuestions) * 100).toInt();
}

// Example: 7 correct / 8 total = 87.5% → 87
```

---

### **"How do I find topics to improve?"**
📍 File: `models.dart`, Lines: 134-142

```dart
List<String> getTopicsToImprove() {
  final mastery = getTopicMastery();

  // Find topics with score < 70%
  return mastery.entries
      .where((e) => e.value < 70)  // Less than 70%
      .map((e) => e.key)
      .toList();
}

// Returns: ['Logic', 'Problem Solving'] if they score below 70%
```

---

### **"How do I show the performance message?"**
📍 File: `results_screen.dart`, Lines: 438-444

```dart
String _getScoreMessage(int score) {
  if (score >= 90) return 'Exceptionnel! 🌟';  // Outstanding
  if (score >= 80) return 'Excellent! ⭐';
  if (score >= 70) return 'Bien! 👍';          // Good
  if (score >= 60) return 'Passable! 📚';      // Fair
  return 'Continuez à pratiquer! 💪';          // Keep practicing
}
```

---

### **"How do I navigate to results screen?"**
📍 File: `home_screen.dart`, Lines: 331-350

```dart
Navigator.push(
  context,
  PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        ResultsScreen(userProfile: _userProfile),  // Go to results
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(  // Fade animation
        opacity: animation,
        child: child,
      );
    },
  ),
);
```

---

### **"How do I create an animated button?"**
📍 File: `animated_button.dart`, Lines: 35-70

```dart
void _onTapDown(TapDownDetails details) {
  _animationController.forward();  // Shrink button
}

void _onTapUp(TapUpDetails details) {
  _animationController.reverse();  // Return to normal
  widget.onPressed();  // Execute action
}

// Result: Button presses smoothly
```

---

### **"How do I create a decorative header?"**
📍 File: `decorative_header.dart`, Lines: 5-46

```dart
DecorativeHeader(
  title: 'Maîtrisez vos Compétences',  // Title
  subtitle: 'Testez votre connaissance',  // Subtitle
  emoji: '🎓',  // Large emoji
  accentColor: const Color(0xFFFF9800),  // Orange
)

// Creates beautiful card with gradient background
```

---

## 🔧 **Code Patterns - How to Do Common Things**

### **Pattern 1: Create a Button**
```dart
GestureDetector(
  onTap: () {
    // Action when clicked
  },
  child: Container(
    decoration: BoxDecoration(
      color: Colors.orange,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text('Click Me'),
  ),
)
```

---

### **Pattern 2: Display Conditional Text**
```dart
Text(
  score >= 70 ? 'Bien! 👍' : 'À améliorer ⚠️',
  // If score >= 70, show "Bien!", else show "À améliorer"
)
```

---

### **Pattern 3: Create an Animated Card**
```dart
ScaleTransition(
  scale: Tween<double>(begin: 0, end: 1).animate(
    CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
  ),
  child: Container(
    // Your card content
  ),
)
```

---

### **Pattern 4: Loop Through List of Items**
```dart
...List.generate(
  items.length,  // Loop 8 times for 8 questions
  (index) {
    return Container(
      child: Text('Item ${index + 1}'),
    );
  },
)
```

---

### **Pattern 5: Check if Answer is Correct**
```dart
bool isCorrect = selectedAnswer == question.correctAnswer;

// Example:
// selectedAnswer = 1 (user clicked B)
// correctAnswer = 1 (B is correct)
// isCorrect = true ✓
```

---

## 📊 **Data Structure Quick Reference**

### **Topic**
```dart
Topic(
  id: 'math',                          // Unique identifier
  name: 'Mathématiques',               // Display name
  icon: '🔢',                          // Emoji icon
  color: const Color(0xFFFF9800),     // Orange color
)
```

### **Question**
```dart
Question(
  id: 'q1',                           // Unique ID
  topicId: 'math',                    // Which topic
  text: 'Quel est 15 + 27?',         // Question text
  options: ['32', '42', '52', '62'],  // 4 answer choices
  correctAnswer: 1,                   // Correct is option B (index 1)
)
```

### **Answer**
```dart
Answer(
  questionId: 'q1',      // Which question
  selectedAnswer: 1,     // User clicked B (index 1)
  isCorrect: true,       // Is it right or wrong?
)
```

### **QuizAttempt**
```dart
QuizAttempt(
  id: 'attempt_1',                // Unique ID
  date: DateTime.now(),           // When taken
  answers: [answer1, answer2...], // All 8 answers
  totalQuestions: 8,              // Always 8
)

// Properties:
attempt.correctAnswers     // 7 (how many correct)
attempt.percentageScore    // 87 (calculated percentage)
```

---

## 🎨 **Color Reference**

```dart
const Color(0xFFFF9800)   // Orange - Primary color
const Color(0xFF4CAF50)   // Green - Secondary color
const Color(0xFF1B5E20)   // Dark Green - Text
const Color(0xFFFFC107)   // Amber - Warning
Colors.grey[300]          // Light gray - Disabled
Colors.white              // White - Background
```

---

## 🇫🇷 **French Text Reference**

| English | French | Location |
|---------|--------|----------|
| Welcome | Bienvenue | home_screen.dart |
| Start Quiz | Commencer un Quiz | home_screen.dart |
| Previous | Précédent | quiz_screen.dart |
| Next | Suivant | quiz_screen.dart |
| Finish | Terminer | quiz_screen.dart |
| Overview | Aperçu | results_screen.dart |
| Topics | Sujets | results_screen.dart |
| History | Historique | results_screen.dart |
| Excellent | Excellent | results_screen.dart |
| Keep practicing | Continuez à pratiquer | results_screen.dart |

---

## 🚀 **Common Tasks - Quick How-To**

### **Task 1: Add a New Question**
Go to: `home_screen.dart`, Line 64

Find this section and add:
```dart
Question(
  id: 'q9',
  topicId: 'math',
  text: 'What is 12 + 8?',
  options: ['16', '18', '20', '22'],
  correctAnswer: 2,  // "20" is correct
),
```

---

### **Task 2: Change the Welcome Message**
Go to: `home_screen.dart`, Line 200

Change:
```dart
Text(
  'Bienvenue, ${_userProfile.name}! 👋',
  // Change this text ☝️
),
```

---

### **Task 3: Change Button Color**
Go to: `animated_button.dart`, Line 50

Change:
```dart
gradient: const LinearGradient(
  colors: [
    Color(0xFFFF9800),    // Change these colors
    Color(0xFF4CAF50),    // ☝️
  ],
),
```

---

### **Task 4: Add a New Topic**
Go to: `home_screen.dart`, Line 37

Find the topics list and add:
```dart
Topic(
  id: 'science',
  name: 'Science',
  icon: '🔬',
  color: const Color(0xFF2196F3),  // Blue color
),
```

---

### **Task 5: Change Animation Duration**
Go to: `quiz_screen.dart`, Line 30

Change:
```dart
_animationController = AnimationController(
  duration: const Duration(milliseconds: 600),  // Change this number
  // 1000 = 1 second, 500 = 0.5 seconds
  vsync: this,
);
```

---

## 🔍 **Debug: Find the Bug**

### **Problem: Quiz doesn't complete**
Solution: Check `quiz_screen.dart` lines 94-118, make sure `_completeQuiz()` saves all answers

### **Problem: Answers not showing correctly**
Solution: Check `models.dart` lines 44-47, verify score calculation

### **Problem: Button doesn't respond**
Solution: Check `animated_button.dart` lines 44-48, ensure `onTap` is defined

### **Problem: Topics not showing**
Solution: Check `home_screen.dart` line 37, verify topics are created with all properties

### **Problem: Text appears cut off**
Solution: Wrap Text in `Expanded()` or `SizedBox()`, check padding/margin

---

## 📱 **Screen Structure - What's Where**

### **HomeScreen Sections**
```
Line 194-216   → Welcome message & subtitle
Line 220-233   → Decorative header card
Line 237-298   → Statistics cards (Attempts, Avg Score)
Line 301-353   → Action buttons (Start Quiz, View Results)
Line 355-440   → Recent attempts list
```

### **QuizScreen Sections**
```
Line 141-210   → Progress bar & question counter
Line 214-283   → Question text & options
Line 287-363   → Navigation buttons (Previous/Next/Finish)
```

### **ResultsScreen Sections**
```
Line 91-108    → Tab navigation buttons
Line 141-289   → Overview tab content
Line 317-361   → Topics tab content
Line 364-406   → History tab content
```

---

## ✨ **Understanding Animations**

### **Slide Transition (Left to Right)**
```dart
SlideTransition(
  position: Tween<Offset>(
    begin: const Offset(-1, 0),   // Start: left (-1)
    end: Offset.zero,             // End: center (0)
  ).animate(...)
)
// Element slides in from left side
```

### **Scale Transition (Grow)**
```dart
ScaleTransition(
  scale: Tween<double>(
    begin: 0,   // Start: invisible
    end: 1,     // End: normal size
  ).animate(...)
)
// Element grows from tiny to full size
```

### **Fade Transition (Appear)**
```dart
FadeTransition(
  opacity: Tween<double>(
    begin: 0,   // Start: invisible
    end: 1,     // End: visible
  ).animate(...)
)
// Element fades in from transparent to solid
```

---

## 🎯 **Key Takeaways**

| Concept | Simple Explanation |
|---------|-------------------|
| **Models** | How data looks (like templates) |
| **Screens** | Different pages of the app |
| **Widgets** | Building blocks (buttons, text, cards) |
| **State** | Information that changes |
| **Animation** | Smooth movement effects |
| **Navigation** | Moving between screens |
| **Logic** | How calculations work |

---

**Bookmark this page to quickly find code sections!** 🔖

Happy coding! 🎉
