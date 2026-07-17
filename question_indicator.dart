import 'package:flutter/material.dart';

import '../../core/constants.dart';

/// Yuqoridagi 1,2,3... raqamli navbat indikatorlari.
/// Ishlangan savol — yashil, joriy savol — ajratilgan (primary), qolganlari neytral.
class QuestionIndicator extends StatelessWidget {
  const QuestionIndicator({
    super.key,
    required this.totalQuestions,
    required this.currentIndex,
    required this.answeredIndices,
    required this.onTap,
  });

  final int totalQuestions;
  final int currentIndex;
  final Set<int> answeredIndices;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: totalQuestions,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final bool isAnswered = answeredIndices.contains(index);
          final bool isCurrent = index == currentIndex;

          Color background;
          Color foreground = Colors.white;
          if (isCurrent) {
            background = AppColors.primary;
          } else if (isAnswered) {
            background = AppColors.success;
          } else {
            background = AppColors.neutral;
            foreground = AppColors.textDark;
          }

          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: background,
                shape: BoxShape.circle,
                border: isCurrent
                    ? Border.all(color: AppColors.textDark, width: 2)
                    : null,
              ),
              alignment: Alignment.center,
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  color: foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
