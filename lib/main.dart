import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:kockica/gradient_container.dart';

void main() {
  runApp(MaterialApp(
      home: Scaffold(
    body: GradientContainer(
      colors: [
        Colors.deepPurple,
        Colors.indigo,
      ],
    ),
  )));
}
