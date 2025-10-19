class CardModel {
  final String id;
  final int pairId;
  final String emoji;
  bool isFlipped;
  bool isMatched;

  CardModel({
    required this.id,
    required this.pairId,
    required this.emoji,
    this.isFlipped = false,
    this.isMatched = false,
  });

  CardModel copyWith({
    String? id,
    int? pairId,
    String? emoji,
    bool? isFlipped,
    bool? isMatched,
  }) {
    return CardModel(
      id: id ?? this.id,
      pairId: pairId ?? this.pairId,
      emoji: emoji ?? this.emoji,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }
}
