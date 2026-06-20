import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:orbitals/space_debris.dart';

class Earth extends CircleComponent with CollisionCallbacks {
  double _flashTimer = 0;
  final Color _normalColor = const Color(0xFF1E88E5);
  final Color _flashColor = const Color(0xFFE53935);

  Earth({required double radius, required Anchor anchor})
    : super(
        radius: radius,
        anchor: anchor,
        paint: Paint()..color = const Color(0xFF1E88E5),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_flashTimer > 0) {
      _flashTimer -= dt;
      if (_flashTimer <= 0) {
        paint.color = _normalColor;
      }
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is SpaceDebris) {
      paint.color = _flashColor;
      _flashTimer = 0.2;
    }
  }
}
