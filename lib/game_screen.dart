import 'package:flutter/material.dart';
import 'package:flutter_memory_game/controller.dart';
import 'package:flutter_memory_game/game.dart';
import 'package:flutter_memory_game/game_card.dart';
import 'package:provider/provider.dart';
//import 'package:provider/provider.dart';
//import '../controllers/game_controller.dart';
//import '../models/game_state.dart';
//import '../widgets/game_card.dart';

class GameScreen extends StatelessWidget {
  final Difficulty difficulty;

  const GameScreen({Key? key, required this.difficulty}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameController()..initializeGame(difficulty),
      child: _GameScreenContent(difficulty: difficulty),
    );
  }
}

class _GameScreenContent extends StatelessWidget {
  final Difficulty difficulty;

  const _GameScreenContent({Key? key, required this.difficulty}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GameController>();
    final gameState = controller.gameState;
    final config = DifficultyConfig.configs[difficulty]!;

    if (gameState.isGameComplete) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showWinDialog(context, gameState.moves);
      });
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.home, color: Colors.white),
                    ),
                    Column(
                      children: [
                        Text(
                          'Moves: ${gameState.moves}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Pairs: ${gameState.matchedPairs}/${gameState.cards.length ~/ 2}',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () => controller.resetGame(difficulty),
                      icon: const Icon(Icons.refresh, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: config.gridColumns,
                      childAspectRatio: 1,
                    ),
                    itemCount: gameState.cards.length,
                    itemBuilder: (context, index) {
                      final card = gameState.cards[index];
                      return GameCard(
                        card: card,
                        onTap: () => controller.flipCard(card.id),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showWinDialog(BuildContext context, int moves) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          '🎉 Congratulations!',
          style: TextStyle(color: Colors.white, fontSize: 28),
          textAlign: TextAlign.center,
        ),
        content: Text(
          'You completed the game in $moves moves!',
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 18),
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<GameController>().resetGame(difficulty);
            },
            child: const Text('Play Again', style: TextStyle(color: Color(0xFF7C3AED))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Home', style: TextStyle(color: Color(0xFF7C3AED))),
          ),
        ],
      ),
    );
  }
}
