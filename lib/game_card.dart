import 'package:flutter/material.dart';
//import 'package:flutter_memory_game/CardModel.dart';
import 'package:flutter_memory_game/models.dart';
//import '../models/card_model.dart';

class GameCard extends StatelessWidget {
  final CardModel card;
  final VoidCallback onTap;

  const GameCard({
    Key? key,
    required this.card,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: card.isMatched ? null : onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (Widget child, Animation<double> animation) {
          final rotate = Tween(begin: 0.0, end: 1.0).animate(animation);
          return AnimatedBuilder(
            animation: rotate,
            builder: (context, child) {
              final isUnder = rotate.value > 0.5;
              var tilt = ((rotate.value - 0.5).abs() - 0.5) * 0.003;
              tilt *= isUnder ? -1.0 : 1.0;
              final value = isUnder ? 180 - (rotate.value * 180) : rotate.value * 180;
              return Transform(
                transform: Matrix4.rotationY(value * 3.1415927 / 180)..setEntry(3, 0, tilt),
                alignment: Alignment.center,
                child: child,
              );
            },
            child: child,
          );
        },
        child: card.isFlipped
            ? _buildFront()
            : _buildBack(),
      ),
    );
  }

  Widget _buildBack() {
    return Container(
      key: const ValueKey('back'),
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4C1D95), Color(0xFF7C3AED)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.help_outline,
          size: 48,
          color: Colors.white.withOpacity(0.8),
        ),
      ),
    );
  }

  Widget _buildFront() {
    return Container(
      key: const ValueKey('front'),
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: card.isMatched 
            ? Colors.grey.shade800.withOpacity(0.5)
            : const Color(0xFF1E1B4B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: card.isMatched 
              ? Colors.grey
              : const Color(0xFF7C3AED),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: card.isMatched
                ? Colors.grey.withOpacity(0.3)
                : Colors.purple.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          card.emoji,
          style: TextStyle(
            fontSize: 48,
            color: card.isMatched 
                ? Colors.white.withOpacity(0.5)
                : Colors.white,
          ),
        ),
      ),
    );
  }
}
