import 'package:flutter/material.dart';

class Tile {
  final Color color;
  final bool isSelected;

  Tile({required this.color, this.isSelected = false});
}

class GameStateEntity {
  final List<Tile> tiles;

  GameStateEntity({required this.tiles});

  factory GameStateEntity.initial() {
    // Initialize with random colored tiles
    return GameStateEntity(
      tiles: List.generate(
        64,
        (index) => Tile(color: _randomColor()),
      ),
    );
  }

  static Color _randomColor() {
    return Colors.primaries[(DateTime.now().millisecondsSinceEpoch % Colors.primaries.length)];
  }
}