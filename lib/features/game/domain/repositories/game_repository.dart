import '../entities/game_state_entity.dart';

abstract class GameRepository {
  GameStateEntity getInitialGameState();
}