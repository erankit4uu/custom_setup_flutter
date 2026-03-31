import 'package:flutter/material.dart';

class BackgroundPainter extends CustomPainter {
  final Color color;

  BackgroundPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.4)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);

    // Top Right Blob
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.1), 150, paint);

    // Bottom Left Blob
    canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.8), 200, paint);

    // Middle Right Blob
    paint.color = const Color(0xFFF43F5E).withOpacity(0.2); // Secondary color
    canvas.drawCircle(Offset(size.width, size.height * 0.5), 120, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}