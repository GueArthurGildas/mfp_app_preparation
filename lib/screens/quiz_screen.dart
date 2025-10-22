import 'package:flutter/material.dart';
import '../models/models.dart';

class QuizScreen extends StatefulWidget {
  final List<Question> questions;
  final Function(List<Answer>) onComplete;

  const QuizScreen({
    super.key,
    required this.questions,
    required this.onComplete,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  int _currentQuestionIndex = 0;
  final List<int?> _selectedAnswers = [];
  late List<Answer> _answers;

  @override
  void initState() {
    super.initState();
    _selectedAnswers.addAll(List<int?>.filled(widget.questions.length, null));
    _answers = [];
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _goToNextQuestion() {
    if (_selectedAnswers[_currentQuestionIndex] != null) {
      // Record current answer before moving to next question
      _recordCurrentAnswer();

      if (_currentQuestionIndex < widget.questions.length - 1) {
        _animationController.reset();
        setState(() {
          _currentQuestionIndex++;
        });
        _animationController.forward();
      } else {
        _completeQuiz();
      }
    }
  }

  void _goToPreviousQuestion() {
    if (_currentQuestionIndex > 0) {
      _animationController.reset();
      setState(() {
        _currentQuestionIndex--;
      });
      _animationController.forward();
    }
  }

  void _recordCurrentAnswer() {
    final question = widget.questions[_currentQuestionIndex];
    final selectedAnswer = _selectedAnswers[_currentQuestionIndex];

    if (selectedAnswer != null) {
      final isCorrect = selectedAnswer == question.correctAnswer;

      // Check if this answer already exists and update or add
      final existingIndex = _answers.indexWhere((a) => a.questionId == question.id);
      if (existingIndex >= 0) {
        _answers[existingIndex] = Answer(
          questionId: question.id,
          selectedAnswer: selectedAnswer,
          isCorrect: isCorrect,
        );
      } else {
        _answers.add(Answer(
          questionId: question.id,
          selectedAnswer: selectedAnswer,
          isCorrect: isCorrect,
        ));
      }
    }
  }

  void _completeQuiz() {
    // Record the final answer
    _recordCurrentAnswer();

    // Ensure all answers are collected (for any missed questions)
    for (int i = 0; i < widget.questions.length; i++) {
      final question = widget.questions[i];
      final selectedAnswer = _selectedAnswers[i];

      // Check if this question's answer exists in the list
      if (!_answers.any((a) => a.questionId == question.id)) {
        if (selectedAnswer != null) {
          final isCorrect = selectedAnswer == question.correctAnswer;
          _answers.add(Answer(
            questionId: question.id,
            selectedAnswer: selectedAnswer,
            isCorrect: isCorrect,
          ));
        }
      }
    }

    widget.onComplete(_answers);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / widget.questions.length;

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
              // Progress Bar
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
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
                          'Question ${_currentQuestionIndex + 1}/${widget.questions.length}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4CAF50),
                          ),
                        ),
                        Container(
                          width: 40,
                          height: 40,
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
                              '${(progress * 100).toStringAsFixed(0)}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: Colors.grey[300],
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF4CAF50),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Question Section
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(1, 0),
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
                          // Question Text
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFFF9800).withOpacity(0.3),
                                width: 2,
                              ),
                            ),
                            padding: const EdgeInsets.all(20),
                            child: Text(
                              currentQuestion.text,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B5E20),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Options
                          ...List.generate(
                            currentQuestion.options.length,
                            (index) {
                              final isSelected =
                                  _selectedAnswers[_currentQuestionIndex] ==
                                      index;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedAnswers[_currentQuestionIndex] =
                                          index;
                                    });
                                  },
                                  child: _OptionCard(
                                    text: currentQuestion.options[index],
                                    isSelected: isSelected,
                                    index: index,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Navigation Buttons
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: _currentQuestionIndex > 0
                            ? _goToPreviousQuestion
                            : null,
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            color: _currentQuestionIndex > 0
                                ? const Color(0xFF4CAF50)
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _currentQuestionIndex > 0
                                  ? const Color(0xFF4CAF50)
                                  : Colors.grey[400]!,
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              'Précédent',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: _selectedAnswers[_currentQuestionIndex] != null
                            ? _goToNextQuestion
                            : null,
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: _selectedAnswers[_currentQuestionIndex] !=
                                    null
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFFFF9800),
                                      Color(0xFF4CAF50),
                                    ],
                                  )
                                : LinearGradient(
                                    colors: [
                                      Colors.grey[400]!,
                                      Colors.grey[300]!,
                                    ],
                                  ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              _currentQuestionIndex ==
                                      widget.questions.length - 1
                                  ? 'Terminer'
                                  : 'Suivant',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final String text;
  final bool isSelected;
  final int index;

  const _OptionCard({
    required this.text,
    required this.isSelected,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFF9800) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected
              ? const Color(0xFF4CAF50)
              : const Color(0xFFFF9800).withOpacity(0.3),
          width: isSelected ? 3 : 2,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: const Color(0xFFFF9800).withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[300],
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF4CAF50)
                    : Colors.grey[400]!,
              ),
            ),
            child: Center(
              child: Text(
                String.fromCharCode(65 + index), // A, B, C, D
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey[600],
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ),
          if (isSelected)
            Icon(
              Icons.check_circle,
              color: Colors.white,
            ),
        ],
      ),
    );
  }
}
