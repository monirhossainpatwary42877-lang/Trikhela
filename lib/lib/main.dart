import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'l10n.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadLang();
  runApp(const TriKhelaApp());
}

class TriKhelaApp extends StatelessWidget {
  const TriKhelaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TriKhela',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6A3DE8),
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
