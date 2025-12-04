import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) => FavoritesNotifier());

class FavoritesNotifier extends StateNotifier<Set<String>> {
  static const _key = 'favorites';
  FavoritesNotifier() : super({}) {
    _load();
  }
  
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList(_key) ?? [];
    state = favs.toSet();
  }

  Future<void> add(String theory) async {
    state = {...state, theory};
    await _save();
  }

  Future<void> remove(String theory) async {
    state = {...state}..remove(theory);
    await _save();
  }

  bool isFavorite(String theory) {
    return state.contains(theory);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, state.toList());
  }
}
