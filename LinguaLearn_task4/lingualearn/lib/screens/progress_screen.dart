import 'package:flutter/material.dart';
import '../data/vocabulary.dart';
import '../data/learning_tracker.dart';

class ProgressScreen extends StatelessWidget {
  final String language;
  const ProgressScreen({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    final learned = LearningTracker.learnedCount(language);
    final total = vocabulary.length;
    final progress = learned / total;

    return Scaffold(
      appBar: AppBar(title: Text("$language Progress")),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 16,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "$language Words Learned",
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Text(
                "$learned / $total",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(height: 20),
              LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 10,
              ),
              const SizedBox(height: 10),
              const Text("Progress saved per language"),
            ],
          ),
        ),
      ),
    );
  }
}
