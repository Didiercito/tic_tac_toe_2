import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewModel/providers/game_provider.dart';

class PlayerInfo extends StatelessWidget {
  const PlayerInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, gameProvider, child) {
        return Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: gameProvider.currentPlayer == Player.X
                        ? const Color(0xFFFF4757)
                        : const Color(0xFF2A3441).withOpacity(0.5),
                    width: 2,
                  ),
                  color: const Color(0xFF1A1F2E).withOpacity(0.6),
                  boxShadow: gameProvider.currentPlayer == Player.X
                      ? [
                    BoxShadow(
                      color: const Color(0xFFFF4757).withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ]
                      : [],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFFF4757),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Color(0xFFFF4757),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Didi',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'X - ${gameProvider.xWins} wins',
                            style: const TextStyle(
                              color: Color(0xFFFF4757),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: gameProvider.currentPlayer == Player.O
                        ? const Color(0xFF00D4FF)
                        : const Color(0xFF2A3441).withOpacity(0.5),
                    width: 2,
                  ),
                  color: const Color(0xFF1A1F2E).withOpacity(0.6),
                  boxShadow: gameProvider.currentPlayer == Player.O
                      ? [
                    BoxShadow(
                      color: const Color(0xFF00D4FF).withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ]
                      : [],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF00D4FF),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Color(0xFF00D4FF),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Ali',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'O - ${gameProvider.oWins} wins',
                            style: const TextStyle(
                              color: Color(0xFF00D4FF),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
