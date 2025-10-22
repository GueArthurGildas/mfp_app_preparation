import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/animated_button.dart';
import '../widgets/decorative_header.dart';
import 'quiz_screen.dart';
import 'results_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late UserProfile _userProfile;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..forward();

    _userProfile = _initializeSampleData();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  UserProfile _initializeSampleData() {
    final topics = [
      Topic(
        id: 'math',
        name: 'Mathématiques',
        icon: '🔢',
        color: const Color(0xFFFF9800), // Orange
      ),
      Topic(
        id: 'logic',
        name: 'Logique',
        icon: '🧠',
        color: const Color(0xFF4CAF50), // Green
      ),
      Topic(
        id: 'problem_solving',
        name: 'Résolution de Problèmes',
        icon: '💡',
        color: const Color(0xFFFFC107), // Amber
      ),
      Topic(
        id: 'reasoning',
        name: 'Raisonnement',
        icon: '📚',
        color: const Color(0xFF66BB6A), // Light Green
      ),
    ];

    final questions = [
      Question(
        id: 'q1',
        topicId: 'math',
        text: 'Quel est le résultat de 15 + 27?',
        options: ['32', '42', '52', '62'],
        correctAnswer: 1,
      ),
      Question(
        id: 'q2',
        topicId: 'math',
        text: 'Quel est le résultat de 8 × 9?',
        options: ['62', '72', '82', '92'],
        correctAnswer: 1,
      ),
      Question(
        id: 'q3',
        topicId: 'logic',
        text: 'Si tous les chats sont des animaux, et Fluffy est un chat, alors Fluffy est un animal?',
        options: ['Vrai', 'Faux', 'Peut-être', 'Inconnu'],
        correctAnswer: 0,
      ),
      Question(
        id: 'q4',
        topicId: 'logic',
        text: 'Quel nombre vient ensuite: 2, 4, 8, 16, ?',
        options: ['24', '28', '32', '36'],
        correctAnswer: 2,
      ),
      Question(
        id: 'q5',
        topicId: 'problem_solving',
        text: 'Vous avez 3 boîtes. L\'une contient de l\'or, les autres sont vides. Vous choisissez la boîte 1. L\'hôte ouvre la boîte 3 (vide). Devez-vous changer?',
        options: ['Oui', 'Non', 'Peu importe', 'Plus d\'infos'],
        correctAnswer: 0,
      ),
      Question(
        id: 'q6',
        topicId: 'problem_solving',
        text: 'Un train se déplace à 60 km/h. Quelle distance parcourt-il en 2,5 heures?',
        options: ['120 km', '130 km', '140 km', '150 km'],
        correctAnswer: 3,
      ),
      Question(
        id: 'q7',
        topicId: 'reasoning',
        text: 'Complétez le motif: AB, CD, EF, ?',
        options: ['GG', 'GH', 'HG', 'HH'],
        correctAnswer: 1,
      ),
      Question(
        id: 'q8',
        topicId: 'reasoning',
        text: 'Si A = 1, B = 2, C = 3... Quel est Z?',
        options: ['24', '25', '26', '27'],
        correctAnswer: 2,
      ),
    ];

    // Sample attempts
    final attempts = [
      QuizAttempt(
        id: 'attempt1',
        date: DateTime.now().subtract(const Duration(days: 5)),
        totalQuestions: 8,
        answers: [
          Answer(questionId: 'q1', selectedAnswer: 1, isCorrect: true),
          Answer(questionId: 'q2', selectedAnswer: 1, isCorrect: true),
          Answer(questionId: 'q3', selectedAnswer: 0, isCorrect: true),
          Answer(questionId: 'q4', selectedAnswer: 1, isCorrect: false),
          Answer(questionId: 'q5', selectedAnswer: 0, isCorrect: true),
          Answer(questionId: 'q6', selectedAnswer: 3, isCorrect: true),
          Answer(questionId: 'q7', selectedAnswer: 1, isCorrect: true),
          Answer(questionId: 'q8', selectedAnswer: 2, isCorrect: true),
        ],
      ),
      QuizAttempt(
        id: 'attempt2',
        date: DateTime.now().subtract(const Duration(days: 3)),
        totalQuestions: 8,
        answers: [
          Answer(questionId: 'q1', selectedAnswer: 0, isCorrect: false),
          Answer(questionId: 'q2', selectedAnswer: 1, isCorrect: true),
          Answer(questionId: 'q3', selectedAnswer: 0, isCorrect: true),
          Answer(questionId: 'q4', selectedAnswer: 2, isCorrect: true),
          Answer(questionId: 'q5', selectedAnswer: 1, isCorrect: false),
          Answer(questionId: 'q6', selectedAnswer: 3, isCorrect: true),
          Answer(questionId: 'q7', selectedAnswer: 1, isCorrect: true),
          Answer(questionId: 'q8', selectedAnswer: 1, isCorrect: false),
        ],
      ),
    ];

    return UserProfile(
      name: 'John Doe',
      attempts: attempts,
      questions: questions,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Colors.orange.shade50,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with animation
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(-1, 0),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: _animationController,
                        curve: Curves.easeOut,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bienvenue, ${_userProfile.name}! 👋',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFFF9800),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Êtes-vous prêt à évaluer vos connaissances?',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Decorative Header Card
                  ScaleTransition(
                    scale: Tween<double>(begin: 0.8, end: 1).animate(
                      CurvedAnimation(
                        parent: _animationController,
                        curve: const Interval(0.1, 0.6, curve: Curves.elasticOut),
                      ),
                    ),
                    child: DecorativeHeader(
                      title: 'Maîtrisez vos Compétences',
                      subtitle: 'Testez votre connaissance et améliorez-vous',
                      emoji: '🎓',
                      accentColor: const Color(0xFFFF9800),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Stats Cards
                  ScaleTransition(
                    scale: Tween<double>(begin: 0, end: 1).animate(
                      CurvedAnimation(
                        parent: _animationController,
                        curve: const Interval(0.2, 1, curve: Curves.elasticOut),
                      ),
                    ),
                    child: _buildStatsSection(context),
                  ),
                  const SizedBox(height: 32),

                  // Action Buttons
                  FadeTransition(
                    opacity: Tween<double>(begin: 0, end: 1).animate(
                      CurvedAnimation(
                        parent: _animationController,
                        curve: const Interval(0.4, 1, curve: Curves.easeIn),
                      ),
                    ),
                    child: _buildActionButtons(context),
                  ),
                  const SizedBox(height: 32),

                  // Recent Attempts
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1, 0),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: _animationController,
                        curve: const Interval(0.6, 1, curve: Curves.easeOut),
                      ),
                    ),
                    child: _buildRecentAttemptsSection(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Votre Performance',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1B5E20),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                title: 'Tentatives',
                value: '${_userProfile.totalAttempts}',
                icon: '📊',
                color: const Color(0xFFFF9800),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _StatCard(
                title: 'Score Moy.',
                value: '${_userProfile.averageScore.toStringAsFixed(1)}%',
                icon: '⭐',
                color: const Color(0xFF4CAF50),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedButton(
          onPressed: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    QuizScreen(
                  questions: _userProfile.questions,
                  onComplete: (answers) {
                    _showResults(context, answers);
                  },
                ),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return ScaleTransition(
                    scale: animation,
                    child: child,
                  );
                },
              ),
            );
          },
          label: 'Commencer un Quiz',
          icon: '▶️',
          isPrimary: true,
        ),
        const SizedBox(height: 12),
        AnimatedButton(
          onPressed: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    ResultsScreen(userProfile: _userProfile),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return FadeTransition(
                    opacity: animation,
                    child: child,
                  );
                },
              ),
            );
          },
          label: 'Voir les Résultats',
          icon: '📈',
          isPrimary: false,
        ),
      ],
    );
  }

  Widget _buildRecentAttemptsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tentatives Récentes',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1B5E20),
          ),
        ),
        const SizedBox(height: 16),
        ..._userProfile.attempts.map((attempt) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFFF9800).withOpacity(0.3),
                  width: 2,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFFFF9800),
                          const Color(0xFF4CAF50),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '${attempt.percentageScore}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${attempt.correctAnswers}/${attempt.totalQuestions} Correct',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          _formatDate(attempt.date),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    attempt.percentageScore >= 70
                        ? Icons.check_circle
                        : Icons.info,
                    color: attempt.percentageScore >= 70
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFFFFC107),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Aujourd\'hui';
    } else if (difference.inDays == 1) {
      return 'Hier';
    } else if (difference.inDays < 7) {
      return 'Il y a ${difference.inDays} jours';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  void _showResults(BuildContext context, List<Answer> answers) {
    final attempt = QuizAttempt(
      id: 'attempt_${DateTime.now().millisecondsSinceEpoch}',
      date: DateTime.now(),
      answers: answers,
      totalQuestions: _userProfile.questions.length,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Terminé!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${attempt.correctAnswers}/${attempt.totalQuestions}',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF9800),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Score: ${attempt.percentageScore}%',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            icon,
            style: const TextStyle(fontSize: 28),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
