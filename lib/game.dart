//import 'package:flutter_memory_game/CardModel.dart';
import 'package:flutter_memory_game/models.dart';

enum Difficulty { easy, medium, hard }

class DifficultyConfig {
  final int pairs;
  final int gridColumns;

  const DifficultyConfig({
    required this.pairs,
    required this.gridColumns,
  });

  static const Map<Difficulty, DifficultyConfig> configs = {
    Difficulty.easy: DifficultyConfig(pairs: 2, gridColumns: 2),
    Difficulty.medium: DifficultyConfig(pairs: 4, gridColumns: 2),
    Difficulty.hard: DifficultyConfig(pairs: 8, gridColumns: 4),
  };
}

class GameState {
  final List<CardModel> cards;
  final List<CardModel> flippedCards;
  final int matchedPairs;
  final int moves;
  final bool isGameComplete;

  GameState({
    required this.cards,
    this.flippedCards = const [],
    this.matchedPairs = 0,
    this.moves = 0,
    this.isGameComplete = false,
  });

  GameState copyWith({
    List<CardModel>? cards,
    List<CardModel>? flippedCards,
    int? matchedPairs,
    int? moves,
    bool? isGameComplete,
  }) {
    return GameState(
      cards: cards ?? this.cards,
      flippedCards: flippedCards ?? this.flippedCards,
      matchedPairs: matchedPairs ?? this.matchedPairs,
      moves: moves ?? this.moves,
      isGameComplete: isGameComplete ?? this.isGameComplete,
    );
  }
}
