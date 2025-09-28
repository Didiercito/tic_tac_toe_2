import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../viewModel/providers/game_provider.dart';
import 'game_cell.dart';
import 'winning_line_painter.dart';

class GameBoard extends StatefulWidget {
  const GameBoard({super.key});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard>
    with TickerProviderStateMixin {
  late AnimationController _winAnimationController;
  late Animation<double> _winAnimation;

  @override
  void initState() {
    super.initState();
    _winAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _winAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _winAnimationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _winAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, gameProvider, child) {
        if (gameProvider.gameState.gameOver &&
            gameProvider.gameState.winningLine != null) {
          _winAnimationController.forward();
        } else {
          _winAnimationController.reset();
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            // Calcular el tamaño del tablero basado en el espacio disponible
            final availableWidth = constraints.maxWidth;
            final availableHeight = constraints.maxHeight;
            final boardSize = availableWidth < availableHeight
                ? availableWidth
                : availableHeight;

            // Calcular el tamaño de cada celda
            final padding = 20.0;
            final spacing = 10.0;
            final cellSize = (boardSize - (padding * 2) - (spacing * 2)) / 3;

            return Center(
              child: Container(
                width: boardSize,
                height: boardSize,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF00D4FF).withOpacity(0.6),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00D4FF).withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    color: const Color(0xFF0F1419).withOpacity(0.8),
                    child: Stack(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(padding),
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: spacing,
                              mainAxisSpacing: spacing,
                            ),
                            itemCount: 9,
                            itemBuilder: (context, index) {
                              final cell = gameProvider.getCell(index);

                              return GameCell(
                                cell: cell,
                                size: cellSize, // Pasar el tamaño calculado
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  gameProvider.makeMove(index);
                                },
                              );
                            },
                          ),
                        ),

                        if (gameProvider.gameState.winningLine != null)
                          AnimatedBuilder(
                            animation: _winAnimation,
                            builder: (context, child) {
                              return CustomPaint(
                                size: Size(boardSize, boardSize),
                                painter: WinningLinePainter(
                                  winningLine: gameProvider.gameState.winningLine!,
                                  progress: _winAnimation.value,
                                  cellSize: cellSize,
                                  padding: padding,
                                  spacing: spacing,
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}