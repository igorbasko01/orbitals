import 'package:flutter/material.dart';
import 'package:orbitals/orbit_belt.dart';
import '../orbitals_game.dart';
import '../orbiter.dart';
import 'base_menu_page.dart';

class BeltManagementMenuPage extends BaseMenuPage {
  @override
  Widget build(
    BuildContext context,
    OrbitalsGame game,
    VoidCallback pop,
    PushCallback push,
  ) {
    return HUDLayout(
      top: const _BeltManagementHeader(),
      bottom: _BeltManagementControls(game: game, onBack: pop),
    );
  }
}

class _BeltManagementHeader extends StatelessWidget {
  const _BeltManagementHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.adjust,
              size: 20,
              color: const Color(0xFF80CBC4).withValues(alpha: 0.8),
            ),
            const SizedBox(width: 12),
            const Text(
              'BELT CONFIGURATION',
              style: TextStyle(
                color: Color(0xFFE8F1FF),
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 4,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF80CBC4).withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: const Color(0xFF80CBC4).withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Text(
            'ADJUST SATELLITE ORBITS',
            style: TextStyle(
              color: const Color(0xFF80CBC4).withValues(alpha: 0.6),
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
        ),
      ],
    );
  }
}

class _BeltManagementControls extends StatefulWidget {
  final OrbitalsGame game;
  final VoidCallback onBack;

  const _BeltManagementControls({required this.game, required this.onBack});

  @override
  State<_BeltManagementControls> createState() =>
      _BeltManagementControlsState();
}

class _BeltManagementControlsState extends State<_BeltManagementControls> {
  int _selectedBeltIndex = 0;

  /// The currently active orbit belt.
  OrbitBelt get selectedBelt => widget.game.belts[_selectedBeltIndex];

  /// The current count of orbiters on the selected belt.
  int get currentCount => selectedBelt.orbiterCount;

  /// The maximum capacity of the selected belt.
  int get maxSlots => selectedBelt.maxSlots;

  /// Whether the selected belt is full.
  bool get isFull => currentCount >= maxSlots;

  /// Whether the selected belt has no orbiters.
  bool get isEmpty => currentCount == 0;

  /// The color representations of all game belts.
  List<Color> get colors => widget.game.belts.map((b) => b.color).toList();

  /// The active color of the selected belt.
  Color get activeColor => selectedBelt.color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Tab Selection Row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back, color: Colors.white70),
              tooltip: 'Back',
            ),
            const SizedBox(width: 8),
            ...List.generate(widget.game.belts.length, (index) {
              final isSelected = _selectedBeltIndex == index;
              final label = widget.game.belts[index].name;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ChoiceChip(
                  label: Text(
                    label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                      color: isSelected ? Colors.black : Colors.white70,
                    ),
                  ),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedBeltIndex = index;
                      });
                    }
                  },
                  selectedColor: colors[index],
                  backgroundColor: const Color(
                    0xFF1A237E,
                  ).withValues(alpha: 0.3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  showCheckmark: false,
                ),
              );
            }),
          ],
        ),
        const SizedBox(height: 8),
        // Action Controls Row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Decrease Button
            _ActionButton(
              icon: Icons.remove,
              onPressed: isEmpty
                  ? null
                  : () {
                      setState(() {
                        selectedBelt.removeOrbiter();
                      });
                    },
              color: Colors.redAccent,
            ),
            const SizedBox(width: 24),
            // Count indicator
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: Column(
                children: [
                  Text(
                    '$currentCount / $maxSlots',
                    style: TextStyle(
                      color: activeColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const Text(
                    'ORBITERS',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 24),
            // Increase Button
            _ActionButton(
              icon: Icons.add,
              onPressed: isFull
                  ? null
                  : () {
                      setState(() {
                        selectedBelt.addOrbiter(
                          Orbiter(radius: 5, color: activeColor),
                        );
                      });
                    },
              color: activeColor,
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color color;

  const _ActionButton({
    required this.icon,
    this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: isEnabled
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: IconButton(
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: isEnabled
              ? color.withValues(alpha: 0.15)
              : Colors.white.withValues(alpha: 0.02),
          side: BorderSide(
            color: isEnabled
                ? color.withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.05),
            width: 1.5,
          ),
          padding: const EdgeInsets.all(12),
        ),
        icon: Icon(icon, color: isEnabled ? color : Colors.white24, size: 20),
      ),
    );
  }
}
