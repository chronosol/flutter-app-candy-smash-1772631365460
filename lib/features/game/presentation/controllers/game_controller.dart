import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/game_state_entity.dart';
import '../../domain/usecases/update_game_usecase.dart';

final gameProvider = StateNotifierProvider<GameController, GameStateEntity>((ref) {
  return GameController(ref.read);
});

class GameController extends StateNotifier<GameStateEntity> {
  final Reader _read;

  GameController(this._read) : super(GameStateEntity.initial());

  void selectTile(int index) {
    // Call usecase to handle the game logic
    final newState = _read(updateGameUsecase).execute(state, index);
    state = newState;
  }
}