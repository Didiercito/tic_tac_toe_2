import 'package:flutter/material.dart';
import '../../../model/game_model.dart';
import '../../../model/player_model.dart';
import '../../../model/cell_model.dart';

enum Player { X, O }
enum GameStatus { playing, xWins, oWins, draw }

class GameProvider with ChangeNotifier {
  List<Player?> _board = List.filled(9, null);
  Player _currentPlayer = Player.X;
  GameStatus _gameStatus = GameStatus.playing;
  List<int> _winningLine = [];
  int _xWins = 0;
  int _oWins = 0;

  List<Player?> get board => _board;
  Player get currentPlayer => _currentPlayer;
  GameStatus get gameStatus => _gameStatus;
  List<int> get winningLine => _winningLine;
  int get xWins => _xWins;
  int get oWins => _oWins;

  GameModel get gameState => GameModel(
    board: _board.map((player) => _playerToString(player)).toList(),
    currentPlayer: _currentPlayer == Player.X ? 'X' : 'O',
    gameOver: _gameStatus != GameStatus.playing,
    winner: _getWinnerString(),
    winningLine: _winningLine.isNotEmpty ? _winningLine : null,
    player1Score: _xWins,
    player2Score: _oWins,
  );

  PlayerModel get player1 => const PlayerModel(name: 'Jugador X', symbol: 'X');
  PlayerModel get player2 => const PlayerModel(name: 'Jugador O', symbol: 'O');

  PlayerModel get currentPlayerModel =>
      _currentPlayer == Player.X ? player1 : player2;

  CellModel getCell(int index) {
    return CellModel(
      index: index,
      value: _playerToString(_board[index]),
      isWinningCell: _winningLine.contains(index),
    );
  }

  List<CellModel> get cells {
    return List.generate(9, (index) => getCell(index));
  }

  String _playerToString(Player? player) {
    switch (player) {
      case Player.X:
        return 'X';
      case Player.O:
        return 'O';
      case null:
        return '';
    }
  }

  String _getWinnerString() {
    switch (_gameStatus) {
      case GameStatus.xWins:
        return 'X';
      case GameStatus.oWins:
        return 'O';
      case GameStatus.draw:
      case GameStatus.playing:
        return '';
    }
  }

  void makeMove(int index) {
    if (_board[index] != null || _gameStatus != GameStatus.playing) return;

    _board[index] = _currentPlayer;
    _checkWinner();

    if (_gameStatus == GameStatus.playing) {
      _currentPlayer = _currentPlayer == Player.X ? Player.O : Player.X;
    }

    notifyListeners();
  }

  void _checkWinner() {
    final List<List<int>> winPatterns = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8],
      [0, 3, 6], [1, 4, 7], [2, 5, 8],
      [0, 4, 8], [2, 4, 6],
    ];

    for (List<int> pattern in winPatterns) {
      if (_board[pattern[0]] != null &&
          _board[pattern[0]] == _board[pattern[1]] &&
          _board[pattern[1]] == _board[pattern[2]]) {
        _winningLine = pattern;
        _gameStatus = _board[pattern[0]] == Player.X
            ? GameStatus.xWins
            : GameStatus.oWins;

        if (_gameStatus == GameStatus.xWins) {
          _xWins++;
        } else {
          _oWins++;
        }
        return;
      }
    }

    if (!_board.contains(null)) {
      _gameStatus = GameStatus.draw;
    }
  }

  void resetGame() {
    _board = List.filled(9, null);
    _currentPlayer = Player.X;
    _gameStatus = GameStatus.playing;
    _winningLine = [];
    notifyListeners();
  }

  void resetScores() {
    _xWins = 0;
    _oWins = 0;
    resetGame();
  }

  void resetScoresOnly() {
    _xWins = 0;
    _oWins = 0;
    notifyListeners();
  }

  bool canMakeMove(int index) {
    return _board[index] == null && _gameStatus == GameStatus.playing;
  }
}