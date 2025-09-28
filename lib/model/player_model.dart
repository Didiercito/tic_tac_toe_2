class PlayerModel {
  final String name;
  final String symbol;
  final int score;

  const PlayerModel({
    required this.name,
    required this.symbol,
    this.score = 0,
  });

  PlayerModel copyWith({
    String? name,
    String? symbol,
    int? score,
  }) {
    return PlayerModel(
      name: name ?? this.name,
      symbol: symbol ?? this.symbol,
      score: score ?? this.score,
    );
  }
}