import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:orbitals/orbiter.dart';
import 'package:orbitals/earth.dart';

class SpaceDebris extends CircleComponent with CollisionCallbacks {
  final Vector2 velocity;

  SpaceDebris({
    required super.radius,
    required this.velocity,
    super.position,
  }) : super(
         anchor: Anchor.center,
         paint: Paint()..color = Colors.grey,
       );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += velocity * dt;

    // Remove if it goes too far away from the center (e.g., way off screen)
    if (position.length2 > 500 * 500) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Orbiter || other is Earth) {
      removeFromParent();
    }
  }
}
