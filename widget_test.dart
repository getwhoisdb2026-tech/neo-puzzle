import 'package:flutter/material.dart';
import '../models/arrow_tile.dart';
import '../models/aero_level.dart';

/// Manages the live state of an Aero Puzzle board: tile positions,
/// which tiles are cleared, collision checking, undo history, and win
/// detection. No timers, no fail state — every tap is either a valid
/// clear or a gentle no-op ("blocked") as per the design brief.
class BoardController extends ChangeNotifier {
  final AeroLevel level;
  late List<ArrowTile> tiles;
  final List<String> _clearOrder = [];
  String? lastBlockedTileId; // for transient "shake" feedback in the UI

  BoardController(this.level) {
    reset();
  }

  bool get isSolved => tiles.every((t) => t.cleared);

  List<ArrowTile> get activeTiles => tiles.where((t) => !t.cleared).toList();

  void reset() {
    tiles = level.tiles
        .map((t) => ArrowTile(
              id: t.id,
              x: t.x,
              y: t.y,
              direction: t.direction,
            ))
        .toList();
    _clearOrder.clear();
    lastBlockedTileId = null;
    notifyListeners();
  }

  /// Returns true if [tile] has a clear path to the board edge in its
  /// facing direction (no other un-cleared tile in the way).
  bool _canClear(ArrowTile tile) {
    final d = tile.direction.delta;
    int cx = tile.x + d.dx.toInt();
    int cy = tile.y + d.dy.toInt();
    while (cx >= 0 && cx < level.cols && cy >= 0 && cy < level.rows) {
      final blocker = tiles.firstWhere(
        (t) => !t.cleared && t.x == cx && t.y == cy,
        orElse: () => ArrowTile(id: '', x: -1, y: -1, direction: ArrowDirection.up),
      );
      if (blocker.id != '') return false;
      cx += d.dx.toInt();
      cy += d.dy.toInt();
    }
    return true;
  }

  /// Attempts to clear the tile with [id]. Returns true if the move was
  /// valid (tile is now cleared), false if it was blocked.
  bool tap(String id) {
    final tile = tiles.firstWhere((t) => t.id == id);
    if (tile.cleared) return false;

    if (_canClear(tile)) {
      tile.cleared = true;
      _clearOrder.add(id);
      lastBlockedTileId = null;
      notifyListeners();
      return true;
    } else {
      lastBlockedTileId = id;
      notifyListeners();
      return false;
    }
  }

  bool undoLast() {
    if (_clearOrder.isEmpty) return false;
    final lastId = _clearOrder.removeLast();
    final tile = tiles.firstWhere((t) => t.id == lastId);
    tile.cleared = false;
    notifyListeners();
    return true;
  }
}
