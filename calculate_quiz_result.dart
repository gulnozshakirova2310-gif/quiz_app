import '../../data/models/question.dart';
import '../../data/models/quiz_result.dart';

/// Test javoblari asosida yakuniy natijani hisoblovchi sof funksiya.
///
/// Hech qanday side-effect yo'q (I/O, Bloc, UI bilan bog'liqlik yo'q),
/// shuning uchun to'g'ridan-to'g'ri unit test bilan qamrab olinishi mumkin.
///
/// [selectedAnswers] — savol indeksidan tanlangan variant indeksiga xarita.
/// Javob berilmagan savol xato hisoblanadi.
QuizResult calculateQuizResult({
  required List<Question> questions,
  required Map<int, int> selectedAnswers,
  required int timeSpentSeconds,
}) {
  int correct = 0;

  for (int i = 0; i < questions.length; i++) {
    final int? selected = selectedAnswers[i];
    if (selected != null && selected == questions[i].correctOptionIndex) {
      correct++;
    }
  }

  final int total = questions.length;
  final int incorrect = total - correct;

  return QuizResult(
    correctCount: correct,
    incorrectCount: incorrect,
    totalQuestions: total,
    timeSpentSeconds: timeSpentSeconds,
  );
}
