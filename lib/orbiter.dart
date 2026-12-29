import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'package:orbitals/space_debris.dart';

class Orbiter extends CircleComponent with CollisionCallbacks {
  Orbiter({
    required super.radius,
    required Color color,
    super.position,
  }) : super(
         anchor: Anchor.center,
         paint: Paint()..color = color,
       );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox());
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is SpaceDebris) {
      removeFromParent();
    }
  }
}
