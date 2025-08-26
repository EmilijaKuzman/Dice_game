import 'package:flutter/material.dart';
import 'package:kockica/dice_roller.dart';
import 'package:kockica/styled_text.dart';

const startA = Alignment.topLeft;
const endA = Alignment.bottomRight;

class GradientContainer extends StatefulWidget {
  GradientContainer({super.key, required this.colors});
  final List<Color> colors;

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: startA,
          end: endA,
          colors: widget.colors,
        ),
      ),
      child: const Center(
        child: DiceRoller(),
      ),
    );
  }
}
