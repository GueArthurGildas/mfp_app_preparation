import 'package:flutter/material.dart';
import '../models/models.dart';

class ResultsScreen extends StatefulWidget {
  final UserProfile userProfile;

  const ResultsScreen({
    super.key,
    required this.userProfile,
  });

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  int _selectedTab = 0; // 0: Overview, 1: Topics, 2: History

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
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
              Colors.green.shade50,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.orange.shade100,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFFFF9800),
                        ),
                      ),
                    ),
                    Text(
                      'Your Performance',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1B5E20),
                      ),
                    ),
                    SizedBox(width: 40),
                  ],
                ),
              ),

              // Tab Navigation
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    _TabButton(
                      label: 'Aperçu',
                      isActive: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                    const SizedBox(width: 12),
                    _TabButton(
                      label: 'Sujets',
                      isActive: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                    const SizedBox(width: 12),
                    _TabButton(
                      label: 'Historique',
                      isActive: _selectedTab == 2,
                      onTap: () => setState(() => _selectedTab = 2),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Tab Content
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: FadeTransition(
                      opacity: Tween<double>(begin: 0, end: 1).animate(
                        CurvedAnimation(
                          parent: _animationController,
                          curve: Curves.easeIn,
                        ),
                      ),
                      child: _buildTabContent(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 0:
        return _buildOverviewTab();
      case 1:
        return _buildTopicsTab();
      case 2:
        return _buildHistoryTab();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildOverviewTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Overall Score Card
        ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1).animate(
            CurvedAnimation(
              parent: _animationController,
              curve: const Interval(0.0, 0.5, curve: Curves.elasticOut),
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFF9800),
                  Color(0xFF4CAF50),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF9800).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                Text(
                  'Average Score',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${widget.userProfile.averageScore.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    fontSize: 56,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                _buildScoreIndicator(
                  widget.userProfile.averageScore / 100,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Stats Grid
        Row(
          children: [
            Expanded(
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(-1, 0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: _animationController,
                    curve: const Interval(0.2, 0.7, curve: Curves.easeOut),
                  ),
                ),
                child: _StatBox(
                  title: 'Tentatives',
                  value: '${widget.userProfile.totalAttempts}',
                  icon: '📝',
                  color: const Color(0xFFFF9800),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: _animationController,
                    curve: const Interval(0.2, 0.7, curve: Curves.easeOut),
                  ),
                ),
                child: _StatBox(
                  title: 'Meilleur Score',
                  value: widget.userProfile.attempts.isNotEmpty
                      ? '${widget.userProfile.attempts.map((a) => a.percentageScore).reduce((a, b) => a > b ? a : b)}%'
                      : 'N/A',
                  icon: '🏆',
                  color: const Color(0xFF4CAF50),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Topics to Improve
        Text(
          'Sujets à Améliorer',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1B5E20),
          ),
        ),

        const SizedBox(height: 12),

        if (widget.userProfile.getTopicsToImprove().isEmpty)
          Container(
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF4CAF50)),
            ),
            padding: const EdgeInsets.all(16),
            child: const Text(
              '🎉 Excellent! Vous avez maîtrisé tous les sujets!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF1B5E20),
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        else
          ..._buildImprovementList(),

        const SizedBox(height: 24),
      ],
    );
  }

  List<Widget> _buildImprovementList() {
    final topicsToImprove = widget.userProfile.getTopicsToImprove();
    final mastery = widget.userProfile.getTopicMastery();

    return List.generate(
      topicsToImprove.length,
      (index) {
        final topicId = topicsToImprove[index];
        final score = mastery[topicId] ?? 0;

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _TopicImprovementCard(
            topicId: topicId,
            score: score,
            animationDelay: index * 0.1,
            animationController: _animationController,
          ),
        );
      },
    );
  }

  Widget _buildTopicsTab() {
    final mastery = widget.userProfile.getTopicMastery();

    if (mastery.isEmpty) {
      return Center(
        child: Text(
          'Aucune donnée de sujet disponible pour l\'instant',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ...mastery.entries.toList().asMap().entries.map((entry) {
          final index = entry.key;
          final topicId = entry.value.key;
          final score = entry.value.value;

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: _animationController,
                  curve: Interval(
                    index * 0.1,
                    0.6 + (index * 0.1),
                    curve: Curves.easeOut,
                  ),
                ),
              ),
              child: _TopicCard(
                topicId: topicId,
                score: score,
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildHistoryTab() {
    if (widget.userProfile.attempts.isEmpty) {
      return Center(
        child: Text(
          'Pas encore de tentatives. Commencez un quiz!',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ...widget.userProfile.attempts
            .asMap()
            .entries
            .map((entry) {
              final index = entry.key;
              final attempt = entry.value;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(-1, 0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: _animationController,
                      curve: Interval(
                        index * 0.1,
                        0.6 + (index * 0.1),
                        curve: Curves.easeOut,
                      ),
                    ),
                  ),
                  child: _AttemptCard(attempt: attempt),
                ),
              );
            })
            .toList()
            .reversed
            .toList(),
      ],
    );
  }

  Widget _buildScoreIndicator(double score) {
    final percentage = (score * 100).toInt();

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: score,
            minHeight: 8,
            backgroundColor: Colors.white30,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _getScoreMessage(percentage),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  String _getScoreMessage(int score) {
    if (score >= 90) return 'Exceptionnel! 🌟';
    if (score >= 80) return 'Excellent! ⭐';
    if (score >= 70) return 'Bien! 👍';
    if (score >= 60) return 'Passable! 📚';
    return 'Continuez à pratiquer! 💪';
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFFF9800) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isActive ? const Color(0xFFFF9800) : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.grey[600],
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String title;
  final String value;
  final String icon;
  final Color color;

  const _StatBox({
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
        border: Border.all(color: color.withOpacity(0.3), width: 2),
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

class _TopicCard extends StatelessWidget {
  final String topicId;
  final int score;

  const _TopicCard({
    required this.topicId,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    final topicName = _getTopicName(topicId);
    final topicIcon = _getTopicIcon(topicId);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: score >= 70 ? const Color(0xFF4CAF50) : const Color(0xFFFFC107),
          width: 2,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Text(topicIcon, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  topicName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: score / 100,
                    minHeight: 6,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      score >= 70 ? const Color(0xFF4CAF50) : const Color(0xFFFFC107),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$score%',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: score >= 70 ? const Color(0xFF4CAF50) : const Color(0xFFFFC107),
            ),
          ),
        ],
      ),
    );
  }

  String _getTopicName(String id) {
    const names = {
      'math': 'Mathematics',
      'logic': 'Logic',
      'problem_solving': 'Problem Solving',
      'reasoning': 'Reasoning',
    };
    return names[id] ?? id;
  }

  String _getTopicIcon(String id) {
    const icons = {
      'math': '🔢',
      'logic': '🧠',
      'problem_solving': '💡',
      'reasoning': '📚',
    };
    return icons[id] ?? '📖';
  }
}

class _TopicImprovementCard extends StatelessWidget {
  final String topicId;
  final int score;
  final double animationDelay;
  final AnimationController animationController;

  const _TopicImprovementCard({
    required this.topicId,
    required this.score,
    required this.animationDelay,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    final topicName = _getTopicName(topicId);
    final topicIcon = _getTopicIcon(topicId);
    final gap = 70 - score;

    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: animationController,
          curve: Interval(
            animationDelay,
            animationDelay + 0.4,
            curve: Curves.easeOut,
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFFF9800).withOpacity(0.5),
            width: 2,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(topicIcon, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        topicName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                      Text(
                        'Actuel: $score% • Cible: 70%',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: score / 100,
                minHeight: 8,
                backgroundColor: Colors.grey[300],
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFFFF9800),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Il vous faut $gap% de plus pour maîtriser ce sujet',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF1B5E20),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getTopicName(String id) {
    const names = {
      'math': 'Mathematics',
      'logic': 'Logic',
      'problem_solving': 'Problem Solving',
      'reasoning': 'Reasoning',
    };
    return names[id] ?? id;
  }

  String _getTopicIcon(String id) {
    const icons = {
      'math': '🔢',
      'logic': '🧠',
      'problem_solving': '💡',
      'reasoning': '📚',
    };
    return icons[id] ?? '📖';
  }
}

class _AttemptCard extends StatelessWidget {
  final QuizAttempt attempt;

  const _AttemptCard({required this.attempt});

  @override
  Widget build(BuildContext context) {
    final isGoodScore = attempt.percentageScore >= 70;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isGoodScore
              ? const Color(0xFF4CAF50).withOpacity(0.5)
              : const Color(0xFFFF9800).withOpacity(0.5),
          width: 2,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: isGoodScore
                    ? [const Color(0xFF4CAF50), const Color(0xFF66BB6A)]
                    : [const Color(0xFFFF9800), const Color(0xFFFFC107)],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${attempt.percentageScore}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '${attempt.correctAnswers}/${attempt.totalQuestions}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${attempt.correctAnswers} out of ${attempt.totalQuestions}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDate(attempt.date),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(
            isGoodScore ? Icons.check_circle : Icons.info,
            color: isGoodScore ? const Color(0xFF4CAF50) : const Color(0xFFFF9800),
            size: 24,
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inHours < 1) {
      return 'Just now';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
