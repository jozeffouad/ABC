import 'dart:math';

import 'package:flutter/material.dart';

import 'number_utils.dart';

class QuizGame extends StatefulWidget {
  final String mode;
  const QuizGame({super.key, required this.mode});

  @override
  State<QuizGame> createState() => _QuizGameState();
}

class _QuizGameState extends State<QuizGame> {
  late List<String> allItems;
  int currentIndex = 0;
  String question = '';
  List<String> options = [];

  @override
  void initState() {
    super.initState();
    if (widget.mode == 'letters') {
      allItems = [
        'أ',
        'ب',
        'ت',
        'ث',
        'ج',
        'ح',
        'خ',
        'د',
        'ذ',
        'ر',
        'ز',
        'س',
        'ش',
        'ص',
        'ض',
        'ط',
        'ظ',
        'ع',
        'غ',
        'ف',
        'ق',
        'ك',
        'ل',
        'م',
        'ن',
        'ه',
        'و',
        'ي',
      ];
    } else {
      allItems = List.generate(21, (index) => convertToArabicNumber(index));
    }
    allItems.shuffle();
    loadNextQuestion();
  }

  void loadNextQuestion() {
    if (currentIndex >= allItems.length) {
      currentIndex = 0;
      allItems.shuffle();
    }

    question = allItems[currentIndex];
    currentIndex++;

    options = [question];
    while (options.length < 3) {
      final randomOption = allItems[Random().nextInt(allItems.length)];
      if (!options.contains(randomOption)) {
        options.add(randomOption);
      }
    }
    options.shuffle();

    setState(() {});
  }

  void checkAnswer(String answer) {
    if (answer == question) {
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
    loadNextQuestion();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pinkAccent, Colors.deepPurpleAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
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
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Column(
                children: options.map((opt) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 20,
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        minimumSize: const Size(double.infinity, 60),
                      ),
                      onPressed: () => checkAnswer(opt),
                      child: Text(
                        opt,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

