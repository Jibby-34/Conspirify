import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/favorites_provider.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favs = ref.watch(favoritesProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: favs.isEmpty
          ? const Center(
              child: Text(
                'No favorites yet! 🌟',
                style: TextStyle(color: Colors.white54, fontSize: 22),
              ),
            )
          : ListView.builder(
              itemCount: favs.length,
              itemBuilder: (ctx, i) => Card(
                margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                color: Colors.black87,
                child: ListTile(
                  title: Text(
                    favs.elementAt(i),
                    style: const TextStyle(color: Colors.white),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.pinkAccent),
                    onPressed: () {
                      ref.read(favoritesProvider.notifier).remove(favs.elementAt(i));
                    },
                  ),
                ),
              ),
            ),
    );
  }
}
