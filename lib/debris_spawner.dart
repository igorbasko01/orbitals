import 'dart:math';
import 'package:flame/components.dart';
import 'package:orbitals/space_debris.dart';

class DebrisSpawner extends TimerComponent {
  final Random _random = Random();
  final double spawnRadius;
  final double speed;

  DebrisSpawner({
    super.period = 3.0,
    this.spawnRadius = 250.0,
    this.speed = 30.0,
  }) : super(repeat: true);

  @override
  void onTick() {
    // Pick a random angle for spawn position
    final spawnAngle = _random.nextDouble() * 2 * pi;
    final spawnPosition = Vector2(
      cos(spawnAngle) * spawnRadius,
      sin(spawnAngle) * spawnRadius,
    );

    // Pick a target angle roughly opposite to the spawn angle.
    // Add jitter so it doesn't always go directly through the exact center.
    // This allows some debris to miss Earth entirely.
    final targetAngle = spawnAngle + pi + (_random.nextDouble() - 0.5) * (pi / 2);
    
    // The target position is slightly offset from the center
    final targetOffsetDistance = _random.nextDouble() * 60.0;
    final targetPosition = Vector2(
      cos(targetAngle) * targetOffsetDistance,
      sin(targetAngle) * targetOffsetDistance,
    );

    final velocity = (targetPosition - spawnPosition).normalized() * speed;

    final debris = SpaceDebris(
      radius: 3.5,
      velocity: velocity,
      position: spawnPosition,
    );

    parent?.add(debris);
  }
}
