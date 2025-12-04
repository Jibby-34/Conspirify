import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            SwitchListTile(
              value: darkMode,
              onChanged: (v) => setState(() => darkMode = v),
              title: Text('Dark Mode', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
              activeColor: Theme.of(context).colorScheme.secondary,
            ),
            // Add more settings here
          ],
        ),
      ),
    );
  }
}
