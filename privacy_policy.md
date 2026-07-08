import 'package:flutter/material.dart';

enum ArrowDirection { up, down, left, right }

extension ArrowDirectionX on ArrowDirection {
  /// Grid delta (dx, dy) this arrow slides toward. Grid y grows downward.
  Offset get delta {
    switch (this) {
      case ArrowDirection.up:
        return const Offset(0, -1);
      case ArrowDirection.down:
        return const Offset(0, 1);
      case ArrowDirection.left:
        return const Offset(-1, 0);
      case ArrowDirection.right:
        return const Offset(1, 0);
    }
  }

  double get rotationTurns {
    switch (this) {
      case ArrowDirection.up:
        return 0.75; // pointing up
      case ArrowDirection.right:
        return 0.0;
      case ArrowDirection.down:
        return 0.25;
      case ArrowDirection.left:
        return 0.5;
    }
  }

  static ArrowDirection fromString(String s) {
    switch (s) {
      case 'up':
        return ArrowDirection.up;
      case 'down':
        return ArrowDirection.down;
      case 'left':
        return ArrowDirection.left;
      case 'right':
      default:
        return ArrowDirection.right;
    }
  }
}

class ArrowTile {
  final String id;
  int x;
  int y;
  final ArrowDirection direction;
  bool cleared;

  ArrowTile({
    required this.id,
    required this.x,
    required this.y,
    required this.direction,
    this.cleared = false,
  });

  factory ArrowTile.fromJson(Map<String, dynamic> json) {
    return ArrowTile(
      id: json['id'] as String,
      x: json['x'] as int,
      y: json['y'] as int,
      direction: ArrowDirectionX.fromString(json['dir'] as String),
    );
  }
}
