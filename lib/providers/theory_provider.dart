import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/generator/theory_generator.dart';

class TheoryState {
  final String theory;
  final bool chaos;
  final bool loading;
  final String? error;

  TheoryState({required this.theory, this.chaos = false, this.loading = false, this.error});

  TheoryState copyWith({String? theory, bool? chaos, bool? loading, String? error}) => TheoryState(
    theory: theory ?? this.theory,
    chaos: chaos ?? this.chaos,
    loading: loading ?? this.loading,
    error: error,
  );

  factory TheoryState.initial() => TheoryState(theory: '', chaos: false, loading: false);
}

class TheoryNotifier extends StateNotifier<TheoryState> {
  TheoryNotifier() : super(TheoryState.initial()) {
    generate();
  }
  
  Future<void> generate() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final prompt = GeminiTheoryGenerator.getPrompt(state.chaos);
      final result = await GeminiTheoryGenerator.generate(prompt);
      state = TheoryState(theory: result, chaos: state.chaos, loading: false);
    } catch (e) {
      state = state.copyWith(loading: false, error: 'Error: Could not generate theory');
    }
  }

  void toggleChaos() {
    state = state.copyWith(chaos: !state.chaos);
    generate();
  }
}

final theoryProvider = StateNotifierProvider<TheoryNotifier, TheoryState>((ref) => TheoryNotifier());
