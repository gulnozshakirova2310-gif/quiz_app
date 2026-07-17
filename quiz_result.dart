import 'package:equatable/equatable.dart';

class QuizResult extends Equatable {
  const QuizResult({
    required this.correctCount,
    required this.incorrectCount,
    required this.totalQuestions,
    required this.timeSpentSeconds,
  });

  final int correctCount;
  final int incorrectCount;
  final int totalQuestions;
  final int timeSpentSeconds;

  double get percentage =>
      totalQuestions == 0 ? 0 : (correctCount / totalQuestions) * 100;

  @override
  List<Object?> get props =>
      [correctCount, incorrectCount, totalQuestions, timeSpentSeconds];
}
