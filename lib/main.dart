import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme_data.dart';
import 'widgets/theory_card.dart';
import 'widgets/neon_button.dart';
import 'providers/theory_provider.dart';
import 'providers/favorites_provider.dart';
import 'features/favorites/favorites_screen.dart';
import 'features/share/share_service.dart';
import 'features/ads/ads_service.dart';
import 'features/settings/settings_screen.dart';

void main() {
  runApp(const ProviderScope(child: ConspirifyApp()));
}

class ConspirifyApp extends StatelessWidget {
  const ConspirifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conspirify',
      debugShowCheckedModeBanner: false,
      theme: NeonTheme.theme,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool chaosUnlocked = false;
  @override
  Widget build(BuildContext context) {
    final theoryState = ref.watch(theoryProvider);
    final favs = ref.watch(favoritesProvider);
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              child: Text(
                'Conspirify',
                style: TextStyle(fontSize: 28, color: Colors.white),
                textAlign: TextAlign.center,
              ),
              decoration: BoxDecoration(color: Color(0xFF1a1a2e)),
            ),
            ListTile(
              leading: const Icon(Icons.star),
              title: const Text('Favorites'),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Share as Image'),
              onTap: () {
                final scaffold = ScaffoldMessenger.of(context);
                scaffold.showSnackBar(
                  const SnackBar(content: Text('Sharing as image is only supported on mobile devices.')),
                );
              },
            ),
            const ListTile(
              leading: Icon(Icons.palette),
              title: Text('Themes (soon)'),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            // Logo Placeholder
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.visibility, color: Colors.cyanAccent, size: 50),
                const SizedBox(width: 10),
                const Text(
                  'Conspirify',
                  style: TextStyle(
                      fontSize: 34,
                      fontFamily: 'RobotoMono',
                      color: Color(0xFF00fff7),
                      shadows: [Shadow(blurRadius: 20, color: Color(0xFF00fff7), offset: Offset(0, 0))]),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Theory Card
            Stack(
              alignment: Alignment.topRight,
              children: [
                TheoryCard(state: theoryState),
                IconButton(
                  icon: Icon(
                    favs.contains(theoryState.theory) ? Icons.favorite : Icons.favorite_outline,
                    color: Colors.pinkAccent,
                  ),
                  tooltip: favs.contains(theoryState.theory) ? 'Remove Favorite' : 'Add Favorite',
                  onPressed: theoryState.theory.trim().isEmpty ? null : () {
                    final notifier = ref.read(favoritesProvider.notifier);
                    if (favs.contains(theoryState.theory)) {
                      notifier.remove(theoryState.theory);
                    } else {
                      notifier.add(theoryState.theory);
                    }
                  },
                ),
              ],
            ),
            const Spacer(),
            NeonButton(
              text: 'Generate Theory',
              onPressed: () => ref.read(theoryProvider.notifier).generate(),
            ),
            const SizedBox(height: 18),
            if (chaosUnlocked)...[
              NeonButton(
                text: theoryState.chaos ? 'Chaos Mode: ON' : 'Chaos Mode',
                mini: true,
                onPressed: () => ref.read(theoryProvider.notifier).toggleChaos(),
              ),
              const SizedBox(height: 12),
            ] else ...[
              NeonButton(
                text: 'Unlock Chaos Mode 🎁',
                mini: true,
                onPressed: () async {
                  final reward = RewardedAdService();
                  reward.load(() {
                    setState(() => chaosUnlocked = true);
                  });
                },
              ),
              const SizedBox(height: 12),
            ],
            const BannerAdWidget(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
