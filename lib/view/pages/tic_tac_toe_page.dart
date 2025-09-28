import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../viewModel/providers/game_provider.dart';
import '../widgets/game_board.dart';
import '../widgets/player_info.dart';
import '../widgets/neon_button.dart';
import '../widgets/floating_particles.dart';

class TicTacToeScreen extends StatelessWidget {
  const TicTacToeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const FloatingParticles(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                        },
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Color(0xFF00D4FF),
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'TIC TAC TOE',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00D4FF),
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),

                  const SizedBox(height: 30),

                  const PlayerInfo(),

                  const SizedBox(height: 30),

                  const Expanded(child: GameBoard()),

                  const SizedBox(height: 30),

                  Consumer<GameProvider>(
                    builder: (context, gameProvider, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          NeonButton(
                            text: 'RESET GAME',
                            onPressed: () {
                              HapticFeedback.mediumImpact();
                              gameProvider.resetGame();
                            },
                            color: const Color(0xFFFF4757),
                          ),
                          NeonButton(
                            text: 'RESET SCORES',
                            onPressed: () {
                              HapticFeedback.mediumImpact();
                              gameProvider.resetScores();
                            },
                            color: const Color(0xFF00D4FF),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}