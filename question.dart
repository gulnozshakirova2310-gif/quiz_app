import 'package:equatable/equatable.dart';

class Question extends Equatable {
  const Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctOptionIndex,
  });

  final int id;
  final String text;
  final List<String> options;
  final int correctOptionIndex;

  factory Question.fromJson(Map<String, dynamic> json) {
    final rawOptions = json['options'] as List<dynamic>? ?? const [];
    return Question(
      id: json['id'] as int? ?? 0,
      text: json['question'] as String? ?? '',
      options: rawOptions.map((e) => e.toString()).toList(),
      correctOptionIndex: json['correctIndex'] as int? ?? -1,
    );
  }

  @override
  List<Object?> get props => [id, text, options, correctOptionIndex];
}
