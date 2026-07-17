import 'package:flutter/material.dart';

/// Test uchun umumiy vaqt (soniyalarda) — 20 daqiqa.
const int kQuizDurationSeconds = 20 * 60;

/// Mock ma'lumotni yuklashni simulyatsiya qilish uchun sun'iy kechikish.
const Duration kMockLoadingDelay = Duration(milliseconds: 500);

/// Natija diagrammasi animatsiyasining davomiyligi.
const Duration kResultAnimationDuration = Duration(milliseconds: 1000);

/// Natija foiziga qarab rang chegaralari.
/// 0%   .. kLowResultThreshold      -> qizil (past)
/// kLow .. kMediumResultThreshold   -> to'q sariq (o'rtacha)
/// kMedium .. 100%                  -> yashil (yuqori)
const double kLowResultThreshold = 40;
const double kMediumResultThreshold = 75;

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF2F6FED);
  static const Color success = Color(0xFF2FB380);
  static const Color error = Color(0xFFE5484D);
  static const Color neutral = Color(0xFFE3E6EC);
  static const Color textDark = Color(0xFF1B2430);

  static const Color resultLow = Color(0xFFE5484D);
  static const Color resultMedium = Color(0xFFF5A524);
  static const Color resultHigh = Color(0xFF2FB380);

  /// Foizga qarab natija rangini qaytaradi (bahoni hisoblovchi kod bilan
  /// bir joyda emas, faqat UI qatlamida ishlatiladi).
  static Color forPercentage(double percentage) {
    if (percentage < kLowResultThreshold) return resultLow;
    if (percentage < kMediumResultThreshold) return resultMedium;
    return resultHigh;
  }
}
