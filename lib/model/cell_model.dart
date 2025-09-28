import 'package:flutter/material.dart';

class CellModel {
  final int index;
  final String value;
  final bool isWinningCell;

  const CellModel({
    required this.index,
    required this.value,
    this.isWinningCell = false,
  });

  CellModel copyWith({
    int? index,
    String? value,
    bool? isWinningCell,
  }) {
    return CellModel(
      index: index ?? this.index,
      value: value ?? this.value,
      isWinningCell: isWinningCell ?? this.isWinningCell,
    );
  }

  bool get isEmpty => value.isEmpty;

  bool get canBeTapped => isEmpty;

  Color get symbolColor {
    switch (value) {
      case 'X':
        return const Color(0xFF00FFFF);
      case 'O':
        return const Color(0xFFFF0080);
      default:
        return Colors.transparent;
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CellModel &&
        other.index == index &&
        other.value == value &&
        other.isWinningCell == isWinningCell;
  }

  @override
  int get hashCode {
    return index.hashCode ^ value.hashCode ^ isWinningCell.hashCode;
  }

  @override
  String toString() {
    return 'CellModel(index: $index, value: $value, isWinningCell: $isWinningCell, isEmpty: $isEmpty)';
  }
}