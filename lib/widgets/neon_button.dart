import 'package:flutter/material.dart';

class NeonButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool mini;

  const NeonButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.mini = false,
  });

  @override
  Widget build(BuildContext context) {
    final neonColor = Theme.of(context).colorScheme.primary;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: mini ? 60 : 30, vertical: mini ? 2 : 12),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: mini ? 10 : 22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: LinearGradient(
              colors: mini
                  ? [neonColor.withOpacity(0.75), Colors.purpleAccent]
                  : [neonColor, Colors.pinkAccent],
            ),
            boxShadow: [
              BoxShadow(
                color: neonColor.withOpacity(0.74),
                blurRadius: mini ? 18 : 38,
                spreadRadius: mini ? 0.5 : 1.2,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: 'RobotoMono',
                fontSize: mini ? 14 : 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.6,
                color: Colors.white,
                shadows: [Shadow(blurRadius: 10, color: neonColor, offset: Offset(0, 0))],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
