import 'dart:math';

import 'package:flutter/material.dart';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

final random = Random();

//_ znaci da je privatna
class _DiceRollerState extends State<DiceRoller> {
  var imgNum = 2;
  void rollDice() {
    setState(() {
      imgNum = random.nextInt(6) + 1; //broj od 1 do 5
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/dice-$imgNum.png',
          width: 200,
        ),
        const SizedBox(
          height: 20,
        ),
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            //padding: const EdgeInsets.only(top: 20),
            foregroundColor: Colors.white12,
            textStyle: const TextStyle(fontSize: 28),
          )
          //(){//aninimna funkcija

          // }
          ,
          child: Text("Roll Dice"),
        ),
      ],
    );
  }
}
