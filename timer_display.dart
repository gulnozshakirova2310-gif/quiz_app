import 'package:flutter/material.dart';

import '../../core/constants.dart';

/// mm:ss formatida qolgan vaqtni ko'rsatuvchi widget.
/// Vaqt 60 soniyadan kam qolganda rang qizarib ogohlantiradi.
class TimerDisplay extends StatelessWidget {
  const TimerDisplay({super.key, required this.remainingSeconds});

  final int remainingSeconds;

  String get _formatted {
    final minutes = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final bool isLow = remainingSeconds <= 60;
    final Color color = isLow ? AppColors.error : AppColors.textDark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isLow ? AppColors.error.withOpacity(0.1) : AppColors.neutral,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_outlined, size: 18, color: color),
          const SizedBox(width: 6),
          Text(
            _formatted,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
