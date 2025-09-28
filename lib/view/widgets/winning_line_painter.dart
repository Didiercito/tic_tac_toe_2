import 'package:flutter/material.dart';

class WinningLinePainter extends CustomPainter {
  final List<int> winningLine;
  final double progress;
  final double cellSize;
  final double padding;
  final double spacing;

  const WinningLinePainter({
    required this.winningLine,
    required this.progress,
    required this.cellSize,
    required this.padding,
    required this.spacing,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (winningLine.isEmpty) return;

    final paint = Paint()
      ..color = Colors.green
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final startPos = _getCellCenter(winningLine.first);
    final endPos = _getCellCenter(winningLine.last);

    final currentEnd = Offset.lerp(startPos, endPos, progress)!;
    canvas.drawLine(startPos, currentEnd, paint);
  }

  Offset _getCellCenter(int index) {
    final row = index ~/ 3;
    final col = index % 3;

    final centerX = padding + (col * (cellSize + spacing)) + (cellSize / 2);
    final centerY = padding + (row * (cellSize + spacing)) + (cellSize / 2);

    return Offset(centerX, centerY);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate != this;
  }
}