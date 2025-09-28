class GameModel {
  final List<String> board;
  final String currentPlayer;
  final bool gameOver;
  final String winner;
  final List<int>? winningLine;
  final int player1Score;
  final int player2Score;

  const GameModel({
    required this.board,
    required this.currentPlayer,
    this.gameOver = false,
    this.winner = '',
    this.winningLine,
    this.player1Score = 0,
    this.player2Score = 0,
  });

  GameModel copyWith({
    List<String>? board,
    String? currentPlayer,
    bool? gameOver,
    String? winner,
    List<int>? winningLine,
    int? player1Score,
    int? player2Score,
  }) {
    return GameModel(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      gameOver: gameOver ?? this.gameOver,
      winner: winner ?? this.winner,
      winningLine: winningLine ?? this.winningLine,
      player1Score: player1Score ?? this.player1Score,
      player2Score: player2Score ?? this.player2Score,
    );
  }
}