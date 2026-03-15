import 'dart:math';

import 'package:flutter/material.dart';

import 'number_utils.dart';

class MathGame extends StatefulWidget {
  final String level;
  const MathGame({super.key, required this.level});

  @override
  State<MathGame> createState() => _MathGameState();
}

class _MathGameState extends State<MathGame> {
  late String question;
  late int correctAnswer;
  List<int> options = [];

  @override
  void initState() {
    super.initState();
    generateQuestion();
  }

  void generateQuestion() {
    final rand = Random();
    int a, b, c, d;

    if (widget.level == 'easy') {
      a = rand.nextInt(10);
      b = rand.nextInt(10);
      if (rand.nextBool()) {
        correctAnswer = a + b;
        question = '${convertToArabicNumber(a)} + ${convertToArabicNumber(b)}';
      } else {
        final big = a >= b ? a : b;
        final small = a >= b ? b : a;
        correctAnswer = big - small;
        question =
            '${convertToArabicNumber(big)} - ${convertToArabicNumber(small)}';
      }
    } else if (widget.level == 'medium') {
      a = rand.nextInt(9) + 1;
      b = rand.nextInt(10);
      c = rand.nextInt(10);
      final num1 = a * 10 + b;
      if (rand.nextBool()) {
        correctAnswer = num1 + c;
        question =
            '${convertToArabicNumber(num1)} + ${convertToArabicNumber(c)}';
      } else {
        final big = num1 >= c ? num1 : c;
        final small = num1 >= c ? c : num1;
        correctAnswer = big - small;
        question =
            '${convertToArabicNumber(big)} - ${convertToArabicNumber(small)}';
      }
    } else {
      a = rand.nextInt(9) + 1;
      b = rand.nextInt(10);
      c = rand.nextInt(9) + 1;
      d = rand.nextInt(10);
      final num1 = a * 10 + b;
      final num2 = c * 10 + d;
      if (rand.nextBool()) {
        correctAnswer = num1 + num2;
        question =
            '${convertToArabicNumber(num1)} + ${convertToArabicNumber(num2)}';
      } else {
        final big = num1 >= num2 ? num1 : num2;
        final small = num1 >= num2 ? num2 : num1;
        correctAnswer = big - small;
        question =
            '${convertToArabicNumber(big)} - ${convertToArabicNumber(small)}';
      }
    }

    options = [correctAnswer];
    while (options.length < 3) {
      final fake = correctAnswer + rand.nextInt(5) - 2;
      if (fake >= 0 && !options.contains(fake)) options.add(fake);
    }
    options.shuffle();
    setState(() {});
  }

  void checkAnswer(int answer) {
    if (answer == correctAnswer) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('إجابة صحيحة 🎉', style: TextStyle(fontSize: 18)),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('إجابة خاطئة ❌', style: TextStyle(fontSize: 18)),
        ),
      );
    }
    generateQuestion();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepOrange, Colors.deepPurple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'اختر الإجابة الصحيحة:',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white,
                child: Text(
                  question,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Column(
                children: List.generate(options.length, (index) {
                  late Color btnColor;
                  if (index == 0) {
                    btnColor = Colors.green;
                  } else if (index == 1) {
                    btnColor = Colors.orange;
                  } else {
                    btnColor = Colors.red;
                  }

                  final opt = options[index];

                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: btnColor,
                        minimumSize: const Size(150, 50),
                      ),
                      onPressed: () => checkAnswer(opt),
                      child: Text(
                        convertToArabicNumber(opt),
                        style: const TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

