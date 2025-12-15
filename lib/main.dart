import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

void main() {
  runApp(DiceUp());
}

class DiceUp extends StatefulWidget {
   DiceUp({super.key});

  @override
  State<DiceUp> createState() => _DiceUpState();
}

class _DiceUpState extends State<DiceUp> {
   int leftDiceNumber=1;
   int rightDiceNumber=1;
   Color backgroundColor=Color(0xFFFFCDD2);

void changeDiceFace(){
  setState(() {
    leftDiceNumber=Random().nextInt(6)+1;
    rightDiceNumber=Random().nextInt(6)+1;
    backgroundColor=Color((Random().nextDouble()*0xFFFFFF).toInt()).withOpacity(1);
  });
}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFFFFCDD2),
          centerTitle: true,
          title: Text(
            "Roll the dice and test your luck!",
            style: GoogleFonts.akayaKanadaka(
              color: backgroundColor,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
              fontSize: 27
            ),
          ),
        ),
        backgroundColor: backgroundColor,
        body: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Expanded(child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: GestureDetector(
                      onTap:changeDiceFace,
                      child: Image.asset(width:200, "images/dice$leftDiceNumber.png")),
                  )),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: GestureDetector(
                        onTap:changeDiceFace,
                        child: Image.asset(width:200, "images/dice$rightDiceNumber.png")),
                  )),
                ],
              ),
              SizedBox(height: 30,),
              ElevatedButton(onPressed: changeDiceFace, child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Roll!",
                style: GoogleFonts.lato(
                  color: backgroundColor,
                  fontSize: 30,

                ),),
              ))
            ],
          ),
        ),
      ),
    );
  }
}
