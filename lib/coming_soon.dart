import 'package:flutter/material.dart';
import 'l10n.dart';

class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key, required this.titleKey, required this.icon});

  final String titleKey;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(titleKey))),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 96, color: Colors.amber),
            const SizedBox(height: 16),
            Text(tr('soon'), style: const TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}
