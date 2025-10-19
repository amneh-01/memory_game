import 'package:flutter/foundation.dart';
//import 'package:flutter_memory_game/CardModel.dart';
import 'package:flutter_memory_game/game.dart';
import 'package:flutter_memory_game/models.dart';

class GameController extends ChangeNotifier {
  static const List<String> spaceEmojis = [
    '🚀', '🛸', '👽', '🌟', '🪐', '⭐', '🌙', '☄️',
    '🛰️', '🌌', '🌠', '👾', '🔭', '🌕', '🌎', '🌑',
  ];

  GameState _gameState = GameState(cards: []);
  bool _isProcessing = false;

  GameState get gameState => _gameState;

  void initializeGame(Difficulty difficulty) {
    final config = DifficultyConfig.configs[difficulty]!;
    final selectedEmojis = spaceEmojis.sublist(0, config.pairs);

    final List<CardModel> cards = [];
    for (int i = 0; i < selectedEmojis.length; i++) {
      cards.add(CardModel(
        id: '$i-1',
        pairId: i,
        emoji: selectedEmojis[i],
      ));
      cards.add(CardModel(
        id: '$i-2',
        pairId: i,
        emoji: selectedEmojis[i],
      ));
    }

    cards.shuffle();

    _gameState = GameState(cards: cards);
    _isProcessing = false;
    notifyListeners();
  }

  Future<void> flipCard(String cardId) async {
    if (_isProcessing) return;

    final cardIndex = _gameState.cards.indexWhere((c) => c.id == cardId);
    if (cardIndex == -1) return;

    final card = _gameState.cards[cardIndex];

    if (card.isFlipped || card.isMatched || _gameState.flippedCards.length >= 2) {
      return;
    }

    final updatedCards = List<CardModel>.from(_gameState.cards);
    updatedCards[cardIndex] = card.copyWith(isFlipped: true);

    final flippedCards = [..._gameState.flippedCards, card];

    _gameState = _gameState.copyWith(
      cards: updatedCards,
      flippedCards: flippedCards,
    );
    notifyListeners();

    if (flippedCards.length == 2) {
      _isProcessing = true;
      _gameState = _gameState.copyWith(moves: _gameState.moves + 1);
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 1000));
      _checkMatch();
      _isProcessing = false;
    }
  }

  void _checkMatch() {
    final flipped = _gameState.flippedCards;
    if (flipped.length != 2) return;

    final card1 = flipped[0];
    final card2 = flipped[1];

    final updatedCards = List<CardModel>.from(_gameState.cards);

    if (card1.pairId == card2.pairId) {
      for (int i = 0; i < updatedCards.length; i++) {
        if (updatedCards[i].id == card1.id || updatedCards[i].id == card2.id) {
          updatedCards[i] = updatedCards[i].copyWith(isMatched: true);
        }
      }

      final matchedPairs = _gameState.matchedPairs + 1;
      final totalPairs = _gameState.cards.length ~/ 2;
      final isGameComplete = matchedPairs == totalPairs;

      _gameState = _gameState.copyWith(
        cards: updatedCards,
        flippedCards: [],
        matchedPairs: matchedPairs,
        isGameComplete: isGameComplete,
      );
    } else {
      for (int i = 0; i < updatedCards.length; i++) {
        if (updatedCards[i].id == card1.id || updatedCards[i].id == card2.id) {
          updatedCards[i] = updatedCards[i].copyWith(isFlipped: false);
        }
      }

      _gameState = _gameState.copyWith(
        cards: updatedCards,
        flippedCards: [],
      );
    }

    notifyListeners();
  }

  void resetGame(Difficulty difficulty) {
    initializeGame(difficulty);
  }
}
