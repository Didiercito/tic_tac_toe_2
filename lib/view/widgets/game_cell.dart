import 'package:flutter/material.dart';
import '../../model/cell_model.dart';

class GameCell extends StatelessWidget {
  final CellModel cell;
  final VoidCallback? onTap;
  final double size;

  const GameCell({
    super.key,
    required this.cell,
    this.onTap,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: cell.canBeTapped ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: cell.isWinningCell
              ? Colors.green.withOpacity(0.3)
              : Colors.black.withOpacity(0.5),
          border: Border.all(
            color: cell.isWinningCell
                ? Colors.green
                : const Color(0xFF00FFFF).withOpacity(0.5),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
          boxShadow: cell.isWinningCell
              ? [
            BoxShadow(
              color: Colors.green.withOpacity(0.5),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ]
              : [
            BoxShadow(
              color: const Color(0xFF00FFFF).withOpacity(0.3),
              blurRadius: 5,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontSize: size * 0.5,
              fontWeight: FontWeight.bold,
              color: cell.symbolColor,
              shadows: [
                Shadow(
                  color: cell.symbolColor.withOpacity(0.7),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Text(cell.value),
          ),
        ),
      ),
    );
  }
}