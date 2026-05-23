import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:orbitals/orbiter.dart';

class OrbitBelt extends PositionComponent {
  OrbitBelt({
    required this.radius,
    required this.angularSpeed,
    required this.maxOrbiterRadius,
    required this.color,
    required this.name,
    this.spacingFactor = 1.1,
  }) : super(anchor: Anchor.center);

  final double radius;
  final double angularSpeed;
  final double maxOrbiterRadius;
  final Color color;
  final String name;

  /// The padding factor between orbiters (1.0 = touching, > 1.0 = gap)
  final double spacingFactor;

  /// Calculates the number of orbiters that can physically fit on this belt
  int get maxSlots {
    final circumference = 2 * math.pi * radius;
    final orbiterDiameter = maxOrbiterRadius * 2;
    return (circumference / (orbiterDiameter * spacingFactor)).floor();
  }

  /// The active orbiters on this belt.
  Iterable<Orbiter> get orbiters => children.whereType<Orbiter>();

  /// The number of active orbiters on this belt.
  int get orbiterCount => orbiters.length;

  /// Adds an orbiter to the next available slot on the belt.
  /// Returns true if successful, false if the belt is full.
  bool addOrbiter(Orbiter orbiter) {
    if (orbiterCount >= maxSlots) {
      return false;
    }

    // Distribute orbiters evenly based on the total number of slots
    final slotAngle = (orbiterCount / maxSlots) * 2 * math.pi;

    orbiter.position = Vector2(
      math.cos(slotAngle) * radius,
      math.sin(slotAngle) * radius,
    );

    add(orbiter);
    return true;
  }

  /// Removes the last added orbiter from the belt.
  /// Returns true if successful, false if the belt is empty.
  bool removeOrbiter() {
    if (orbiters.isEmpty) {
      return false;
    }
    remove(orbiters.last);
    return true;
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Rotate the entire belt. All children (orbiters) will rotate with it.
    angle += angularSpeed * dt;
  }
}
