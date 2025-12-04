import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../providers/theory_provider.dart';

class TheoryCard extends StatelessWidget {
  final TheoryState state;
  const TheoryCard({Key? key, required this.state}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final neonColor = Theme.of(context).colorScheme.primary;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: neonColor, width: 2.5),
      ),
      color: Colors.black.withOpacity(0.85),
      elevation: 12,
      margin: const EdgeInsets.symmetric(horizontal: 26, vertical: 6),
      shadowColor: neonColor.withOpacity(0.4),
      child: SizedBox(
        width: double.infinity,
        height: 180,
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Center(
            child: _content(context),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    if (state.loading) {
      return CircularProgressIndicator(color: Theme.of(context).colorScheme.primary);
    }
    if (state.error != null) {
      return Text(
        state.error!,
        style: const TextStyle(color: Colors.redAccent, fontFamily: 'RobotoMono', fontSize: 18),
        textAlign: TextAlign.center,
      );
    }
    if (state.theory.trim().isEmpty) {
      return const Text(
        'Tap Generate Theory!',
        style: TextStyle(color: Colors.white54, fontFamily: 'RobotoMono', fontSize: 18),
      );
    }
    return AnimatedTextKit(
      animatedTexts: [
        TyperAnimatedText(
          state.theory.trim(),
          textStyle: const TextStyle(
            fontFamily: 'RobotoMono',
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
          speed: Duration(milliseconds: 40),
        ),
      ],
      totalRepeatCount: 1,
      isRepeatingAnimation: false,
      displayFullTextOnTap: true,
    );
  }
}
