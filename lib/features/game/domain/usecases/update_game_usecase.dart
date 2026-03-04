import '../entities/game_state_entity.dart';

class UpdateGameUsecase {
  GameStateEntity execute(GameStateEntity currentState, int selectedTileIndex) {
    // This function will contain logic to update game state
    // based on selectedTileIndex and current game rules
    // For example, swapping, matching and clearing logic
    
    // Placeholder logic - just toggle selection for demonstration
    final updatedTiles = List<Tile>.from(currentState.tiles);
    final targetTile = updatedTiles[selectedTileIndex];
    updatedTiles[selectedTileIndex] = Tile(color: targetTile.color, isSelected: !targetTile.isSelected);

    return GameStateEntity(tiles: updatedTiles);
  }
}