import 'dart:ui';
import 'package:flutter/material.dart';

class PremiumBackgroundPainter extends CustomPainter {
  final Color primaryColor;

  PremiumBackgroundPainter({required this.primaryColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // 1. Draw the Base Layer (Subtle Gradient)
    final baseGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        primaryColor.withOpacity(0.05),
        Colors.white,
      ],
    ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, Paint()..shader = baseGradient);

    // 2. The "Top Aura" - Large, soft primary glow
    _drawBlurNode(
        canvas,
        size,
        offset: Offset(size.width * 0.2, size.height * 0.1),
        radius: size.width * 0.8,
        color: primaryColor.withOpacity(0.15)
    );

    // 3. The "Accent Node" - Stronger, smaller circle for visual interest
    _drawBlurNode(
        canvas,
        size,
        offset: Offset(size.width * 0.8, size.height * 0.2),
        radius: size.width * 0.4,
        color: primaryColor.withOpacity(0.1)
    );

    // 4. The "Bottom Fluid Shape"
    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.quadraticBezierTo(
        size.width * 0.25, size.height * 0.65,
        size.width * 0.5, size.height * 0.8
    );
    path.quadraticBezierTo(
        size.width * 0.75, size.height * 0.95,
        size.width, size.height * 0.85
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(
        path,
        Paint()
          ..color = primaryColor.withOpacity(0.03)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 30)
    );
  }

  void _drawBlurNode(Canvas canvas, Size size, {required Offset offset, required double radius, required Color color}) {
    final paint = Paint()
      ..color = color
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.4);
    canvas.drawCircle(offset, radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}