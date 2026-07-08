import 'package:flutter/material.dart';
import 'hub_screen.dart';

void main() {
  runApp(const DualPuzzleApp());
}

class DualPuzzleApp extends StatelessWidget {
  const DualPuzzleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aero Puzzle & NeonLink',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: const HubScreen(),
    );
  }
}
