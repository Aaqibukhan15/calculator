import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

import 'colors.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  double firstNum = 0.0;
  double secondNum = 0.0;
  var input = '';
  var output = '';
  var operation = '';
  var hideInput =false;
  var outputSize=44.0;

  onButtonClick(value) {
    // if value is ac
    if (value == 'AC') {
      input = '';
      output = '';
    } else if (value == "<") {
      if(input.isNotEmpty) {
        input = input.substring(0, input.length - 1);
      }} else if (value == '=') {
      if(input.isNotEmpty) {
        var userInput = input;
        userInput = input.replaceAll("x", "*");
        Parser p = Parser();
        Expression expression = p.parse(userInput);
        ContextModel cm = ContextModel();
        var finalValue = expression.evaluate(EvaluationType.REAL, cm);
        output = finalValue.toString();
        if(output.endsWith(".0")){
          output =output.substring(0,output.length-2);
        }
        input =output;
        hideInput =true;
      } }
    else{
      input= input +value;
      hideInput =false;
      outputSize=34;
    }
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // input output
          Expanded(
              child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12),
            color: Colors.black,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                 hideInput ? '': input,
                  style: TextStyle(fontSize: 48, color: Colors.white),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  output,
                  style: TextStyle(
                      fontSize: outputSize, color: Colors.white.withOpacity(0.7)),
                ),
                SizedBox(
                  height: 30,
                ),
              ],
            ),
          )),
          Row(
            children: [
              button(
                  text: 'AC',
                  buttonBg: AppConstant.operator,
                  tColor: AppConstant.orange),
              button(
                  text: '<',
                  buttonBg: AppConstant.operator,
                  tColor: AppConstant.orange),
              button(text: '', buttonBg: Colors.transparent),
              button(
                  text: '/',
                  buttonBg: AppConstant.operator,
                  tColor: AppConstant.orange),
            ],
          ),
          Row(
            children: [
              button(text: '7'),
              button(text: '8'),
              button(text: '9'),
              button(
                  text: 'x',
                  buttonBg: AppConstant.operator,
                  tColor: AppConstant.orange),
            ],
          ),
          Row(
            children: [
              button(text: '4'),
              button(text: '5'),
              button(text: '6'),
              button(
                  text: '-',
                  buttonBg: AppConstant.operator,
                  tColor: AppConstant.orange),
            ],
          ),
          Row(
            children: [
              button(text: '1'),
              button(text: '2'),
              button(text: '3'),
              button(
                  text: '+',
                  buttonBg: AppConstant.operator,
                  tColor: AppConstant.orange),
            ],
          ),
          Row(
            children: [
              button(
                text: '%',
                buttonBg: AppConstant.operator,
                tColor: AppConstant.orange,
              ),
              button(text: '0'),
              button(text: '.'),
              button(text: '=', buttonBg: Colors.orange),
            ],
          ),
        ],
      ),
    );
  }

  Widget button({text, tColor = Colors.white, buttonBg = AppConstant.button}) {
    return Expanded(
        child: Container(
            margin: EdgeInsets.all(8),
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ), backgroundColor: buttonBg,
                    padding: EdgeInsets.all(22)),
                onPressed: () => onButtonClick(text),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 18,
                    color: tColor,
                    fontWeight: FontWeight.bold,
                  ),
                ))));
  }
}
