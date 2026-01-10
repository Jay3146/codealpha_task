import 'dart:math';
import 'package:flutter/material.dart';
import '../data/vocabulary.dart';

class QuizScreen extends StatefulWidget {
  final String language;
  const QuizScreen({super.key, required this.language});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const total = 10;
  late List<int> questions;
  int index = 0;
  int score = 0;
  bool finished = false;

  @override
  void initState() {
    super.initState();
    startQuiz();
  }

  void startQuiz() {
    questions = List.generate(vocabulary.length, (i) => i)..shuffle();
    questions = questions.take(total).toList();
    index = 0;
    score = 0;
    finished = false;
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return Scaffold(
        appBar: AppBar(title: const Text("Result")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Score: $score / $total",
                  style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(startQuiz);
                },
                child: const Text("Play Again"),
              ),
            ],
          ),
        ),
      );
    }

    final word = vocabulary[questions[index]];
    final random = Random();
    final options = <String>{
      word.translations[widget.language]!,
      vocabulary[random.nextInt(vocabulary.length)]
          .translations[widget.language]!,
      vocabulary[random.nextInt(vocabulary.length)]
          .translations[widget.language]!,
      vocabulary[random.nextInt(vocabulary.length)]
          .translations[widget.language]!,
    }.toList()
      ..shuffle();

    return Scaffold(
      appBar: AppBar(title: const Text("Quiz")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            LinearProgressIndicator(value: (index + 1) / total),
            const SizedBox(height: 20),
            Text("What is the meaning of:",
                style: Theme.of(context).textTheme.titleMedium),
            Text(word.english,
                style:
                    const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            for (var opt in options)
              ElevatedButton(
                onPressed: () {
                  if (opt ==
                      word.translations[widget.language]) score++;
                  if (index == total - 1) {
                    setState(() => finished = true);
                  } else {
                    setState(() => index++);
                  }
                },
                child: Text(opt),
              ),
          ],
        ),
      ),
    );
  }
}
