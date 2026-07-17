import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/constants.dart';

/// Markazda foiz ko'rsatkichli, animatsiyali aylana progress diagrammasi.
///
/// Ekran ochilganda 0% dan [targetPercentage]gacha silliq to'ladi,
/// foiz raqami ham parallel sanab boradi. Rang yakuniy foizga qarab
/// belgilanadi (qizil / to'q sariq / yashil).
///
/// Implementatsiya: AnimationController + CustomPainter (tayyor
/// "quiz"/progress paketlaridan foydalanilmagan).
class ResultChart extends StatefulWidget {
  const ResultChart({
    super.key,
    required this.targetPercentage,
    this.size = 190,
  });

  final double targetPercentage;
  final double size;

  @override
  State<ResultChart> createState() => _ResultChartState();
}

class _ResultChartState extends State<ResultChart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _percentAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: kResultAnimationDuration,
    );
    _percentAnimation = Tween<double>(
      begin: 0,
      end: widget.targetPercentage.clamp(0, 100),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  void dispose() {
    // Muhim: AnimationController albatta dispose qilinishi shart.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color color = AppColors.forPercentage(widget.targetPercentage);

    return AnimatedBuilder(
      animation: _percentAnimation,
      builder: (context, child) {
        final double value = _percentAnimation.value;
        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: CustomPaint(
            painter: _ProgressPainter(percent: value, color: color),
            child: Center(
              child: Text(
                '${value.round()}%',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProgressPainter extends CustomPainter {
  _ProgressPainter({required this.percent, required this.color});

  final double percent;
  final Color color;

  static const double _strokeWidth = 14;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double radius = (size.shortestSide - _strokeWidth) / 2;

    final Paint backgroundPaint = Paint()
      ..color = AppColors.neutral
      ..style = PaintingStyle.stroke
      ..strokeWidth = _strokeWidth;

    canvas.drawCircle(center, radius, backgroundPaint);

    final Paint progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _strokeWidth
      ..strokeCap = StrokeCap.round;

    final double sweepAngle = 2 * pi * (percent / 100);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressPainter oldDelegate) {
    return oldDelegate.percent != percent || oldDelegate.color != color;
  }
}
