import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme_data.dart';
import 'widgets/theory_card.dart';
import 'widgets/neon_button.dart';
import 'providers/theory_provider.dart';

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

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theoryState = ref.watch(theoryProvider);
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              child: Text(
                'Conspirify',
                style: TextStyle(fontSize: 28, color: Colors.white),
                textAlign: TextAlign.center,
              ),
              decoration: BoxDecoration(color: Color(0xFF1a1a2e)),
            ),
            ListTile(leading: Icon(Icons.star), title: Text('Favorites')),
            ListTile(leading: Icon(Icons.share), title: Text('Share as Image')),
            ListTile(leading: Icon(Icons.palette), title: Text('Themes')),
            ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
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
                const Text('Conspirify', style: TextStyle(fontSize: 34, fontFamily: 'RobotoMono', color: Color(0xFF00fff7), shadows: [Shadow(blurRadius: 20, color: Color(0xFF00fff7), offset: Offset(0, 0))])),
              ],
            ),
            const SizedBox(height: 24),
            // Theory Card
            TheoryCard(state: theoryState),
            const Spacer(),
            // Generate Theory Button
            NeonButton(
              text: 'Generate Theory',
              onPressed: () => ref.read(theoryProvider.notifier).generate(),
            ),
            const SizedBox(height: 18),
            // Chaos Mode
            NeonButton(
              text: theoryState.chaos ? 'Chaos Mode: ON' : 'Chaos Mode',
              mini: true,
              onPressed: () => ref.read(theoryProvider.notifier).toggleChaos(),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
