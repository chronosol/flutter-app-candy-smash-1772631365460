import 'package:flutter/material.dart';

class TileModel {
  final Color color;
  final bool isSelected;

  TileModel({required this.color, this.isSelected = false});

  // Conversion logic from Entity to Model if needed
  TileModel.fromEntity(Tile entity)
      : color = entity.color,
        isSelected = entity.isSelected;

  Tile toEntity() => Tile(color: color, isSelected: isSelected);
}