import 'package:flutter/material.dart';

import '../../data/models/question.dart';
import 'answer_option.dart';

const _kOptionLabels = ['A', 'B', 'C', 'D'];

/// Bitta savol va uning variantlarini ko'rsatuvchi widget.
/// Sof taqdimot (presentation) — tanlash logikasi callback orqali tashqariga uzatiladi.
class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.question,
    required this.questionNumber,
    required this.totalQuestions,
    required this.selectedOptionIndex,
    required this.onOptionSelected,
  });

  final Question question;
  final int questionNumber;
  final int totalQuestions;
  final int? selectedOptionIndex;
  final ValueChanged<int> onOptionSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Savol $questionNumber/$totalQuestions',
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          Text(
            question.text,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 20),
          for (int i = 0; i < question.options.length; i++) ...[
            AnswerOption(
              label: i < _kOptionLabels.length ? _kOptionLabels[i] : '${i + 1}',
              text: question.options[i],
              isSelected: selectedOptionIndex == i,
              onTap: () => onOptionSelected(i),
            ),
            if (i != question.options.length - 1) const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
