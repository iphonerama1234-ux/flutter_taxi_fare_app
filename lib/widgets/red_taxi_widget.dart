import 'package:flutter/material.dart';

class RedTaxiWidget extends StatelessWidget {
  final double width;
  final double height;

  const RedTaxiWidget({
    super.key,
    this.width = 128,
    this.height = 84,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _RedTaxiPainter(),
      ),
    );
  }
}

class _RedTaxiPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final signPaint = Paint()..color = const Color(0xFF991B1B);
    final signRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.36, h * 0.04, w * 0.28, h * 0.16),
      Radius.circular(h * 0.04),
    );
    canvas.drawRRect(signRect, signPaint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'TAXI',
        style: TextStyle(
          color: Colors.white,
          fontSize: h * 0.105,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(
      canvas,
      Offset(
        (w - textPainter.width) / 2,
        h * 0.04 + (h * 0.16 - textPainter.height) / 2,
      ),
    );

    final roofPaint = Paint()..color = const Color(0xFFDC2626);
    final roofPath = Path()
      ..moveTo(w * 0.23, h * 0.44)
      ..lineTo(w * 0.30, h * 0.21)
      ..lineTo(w * 0.70, h * 0.21)
      ..lineTo(w * 0.77, h * 0.44)
      ..close();
    canvas.drawPath(roofPath, roofPaint);

    final windshieldPaint = Paint()..color = const Color(0xFF1F2937);
    final windshieldPath = Path()
      ..moveTo(w * 0.27, h * 0.41)
      ..lineTo(w * 0.33, h * 0.25)
      ..lineTo(w * 0.67, h * 0.25)
      ..lineTo(w * 0.73, h * 0.41)
      ..close();
    canvas.drawPath(windshieldPath, windshieldPaint);

    final glarePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..strokeWidth = w * 0.025
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.36, h * 0.39),
      Offset(w * 0.42, h * 0.27),
      glarePaint,
    );

    final bodyPaint = Paint()..color = const Color(0xFFB91C1C);
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.13, h * 0.42, w * 0.74, h * 0.36),
      Radius.circular(h * 0.10),
    );
    canvas.drawRRect(bodyRect, bodyPaint);

    final stripePaint = Paint()..color = const Color(0xFFEF4444);
    canvas.drawRect(
      Rect.fromLTWH(w * 0.16, h * 0.47, w * 0.68, h * 0.06),
      stripePaint,
    );

    final headlightPaint = Paint()..color = const Color(0xFFFDE68A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.56, w * 0.13, h * 0.09),
        Radius.circular(h * 0.025),
      ),
      headlightPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.69, h * 0.56, w * 0.13, h * 0.09),
        Radius.circular(h * 0.025),
      ),
      headlightPaint,
    );

    final grillePaint = Paint()..color = const Color(0xFF450A0A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.35, h * 0.56, w * 0.30, h * 0.10),
        Radius.circular(h * 0.025),
      ),
      grillePaint,
    );

    final bumperPaint = Paint()..color = const Color(0xFF374151);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.15, h * 0.70, w * 0.70, h * 0.10),
        Radius.circular(h * 0.03),
      ),
      bumperPaint,
    );

    final tirePaint = Paint()..color = const Color(0xFF111827);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.78, w * 0.15, h * 0.14),
        Radius.circular(h * 0.04),
      ),
      tirePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.67, h * 0.78, w * 0.15, h * 0.14),
        Radius.circular(h * 0.04),
      ),
      tirePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}