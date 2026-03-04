import '../../domain/entities/game_state_entity.dart';
import '../models/tile_model.dart';

class GameRepositoryImpl {
  GameStateEntity getInitialGameState() {
    // Return an initial game state
    final initialTiles = List.generate(
      64,
      (index) => TileModel(color: _randomColor()),
    );
    return GameStateEntity(tiles: initialTiles);
  }

  static Color _randomColor() {
    return Colors.primaries[(DateTime.now().millisecondsSinceEpoch % Colors.primaries.length)];
  }
}