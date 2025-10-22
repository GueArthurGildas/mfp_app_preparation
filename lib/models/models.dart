// Models for Assessment Master App
import 'package:flutter/material.dart';

class Topic {
  final String id;
  final String name;
  final String icon;
  final Color color;

  Topic({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}


class Question {
  final String id;
  final String topicId;
  final String text;
  final List<String> options;
  final int correctAnswer; // Index of correct option

  Question({
    required this.id,
    required this.topicId,
    required this.text,
    required this.options,
    required this.correctAnswer,
  });
}

class QuizAttempt {
  final String id;
  final DateTime date;
  final List<Answer> answers;
  final int totalQuestions;

  QuizAttempt({
    required this.id,
    required this.date,
    required this.answers,
    required this.totalQuestions,
  });

  int get correctAnswers => answers.where((a) => a.isCorrect).length;

  int get percentageScore => ((correctAnswers / totalQuestions) * 100).toInt();

  Map<String, TopicPerformance> getTopicPerformance(List<Question> questions) {
    final Map<String, TopicPerformance> performance = {};

    for (var i = 0; i < answers.length; i++) {
      final answer = answers[i];
      final question = questions.firstWhere((q) => q.id == answer.questionId);

      if (!performance.containsKey(question.topicId)) {
        performance[question.topicId] = TopicPerformance(
          topicId: question.topicId,
          total: 0,
          correct: 0,
        );
      }

      performance[question.topicId]!.total++;
      if (answer.isCorrect) {
        performance[question.topicId]!.correct++;
      }
    }

    return performance;
  }
}

class Answer {
  final String questionId;
  final int selectedAnswer; // Index of selected option
  final bool isCorrect;

  Answer({
    required this.questionId,
    required this.selectedAnswer,
    required this.isCorrect,
  });
}

class TopicPerformance {
  final String topicId;
  int total;
  int correct;

  TopicPerformance({
    required this.topicId,
    required this.total,
    required this.correct,
  });

  int get score => ((correct / total) * 100).toInt();

  bool get needsImprovement => score < 70;
}

class UserProfile {
  final String name;
  final List<QuizAttempt> attempts;
  final List<Question> questions;

  UserProfile({
    required this.name,
    required this.attempts,
    required this.questions,
  });

  int get totalAttempts => attempts.length;

  double get averageScore {
    if (attempts.isEmpty) return 0;
    final total = attempts.fold<int>(0, (sum, a) => sum + a.percentageScore);
    return total / attempts.length;
  }

  Map<String, int> getTopicMastery() {
    final Map<String, int> mastery = {};

    for (var attempt in attempts) {
      final performance = attempt.getTopicPerformance(questions);
      for (var entry in performance.entries) {
        if (!mastery.containsKey(entry.key)) {
          mastery[entry.key] = entry.value.score;
        } else {
          mastery[entry.key] =
              ((mastery[entry.key]! + entry.value.score) / 2).toInt();
        }
      }
    }

    return mastery;
  }

  List<String> getTopicsToImprove() {
    final mastery = getTopicMastery();
    return mastery.entries
        .where((e) => e.value < 70)
        .map((e) => e.key)
        .toList()
      ..sort((a, b) => mastery[a]!.compareTo(mastery[b]!));
  }
}
