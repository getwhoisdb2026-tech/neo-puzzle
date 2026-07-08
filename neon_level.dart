import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

/// Loads a JSON level file from the app assets and returns it decoded.
class LevelLoader {
  static Future<Map<String, dynamic>> loadJson(String assetPath) async {
    final raw = await rootBundle.loadString(assetPath);
    return json.decode(raw) as Map<String, dynamic>;
  }

  /// Returns an ordered list of asset paths for [count] levels named
  /// level_01.json, level_02.json, ... inside [folder].
  static List<String> levelPaths(String folder, int count) {
    return List.generate(count, (i) {
      final n = (i + 1).toString().padLeft(2, '0');
      return '$folder/level_$n.json';
    });
  }
}
