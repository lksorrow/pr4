import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../repositories/theme_repository.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemeRepository _repository;

  ThemeBloc(this._repository) : super(ThemeState.initial()) {
    on<LoadTheme>((event, emit) async {
      final isDarkMode = await _repository.isDarkMode();
      emit(ThemeState(isDarkMode: isDarkMode));
    });

    on<ToggleTheme>((event, emit) async {
      final newState = !state.isDarkMode;
      await _repository.setDarkMode(newState);
      emit(ThemeState(isDarkMode: newState));
    });
  }
}