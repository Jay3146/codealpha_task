import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/vocabulary.dart';
import '../data/learning_tracker.dart';



class FlashcardScreen extends StatefulWidget {
  final String language;
  const FlashcardScreen({super.key, required this.language});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  final FlutterTts tts = FlutterTts();
  int index = 0;
  bool showTranslation = false;

  final languageCodes = {
    "Spanish": "es-ES",
    "Hindi": "hi-IN",
    "Marathi": "mr-IN",
    "English": "en-US",
  };

  Future<void> speak() async {
    final word = vocabulary[index];
    LearningTracker.markLearned(index, widget.language);
    if (showTranslation) {
      await tts.setLanguage(languageCodes[widget.language]!);
      await tts.speak(word.translations[widget.language]!);
    } else {
      await tts.setLanguage("en-US");
      await tts.speak(word.english);
    }
  }

  @override
  Widget build(BuildContext context) {
    final word = vocabulary[index];

    return Scaffold(
      appBar: AppBar(title: const Text("Flashcards")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Text(
                      showTranslation
                          ? word.translations[widget.language]!
                          : word.english,
                      style: const TextStyle(
                          fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.volume_up),
                      onPressed: speak,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  showTranslation = !showTranslation;
                });
              },
              child: Text(showTranslation
                  ? "Show English"
                  : "Show ${widget.language}"),
            ),
            const SizedBox(height: 20),
            Text("${index + 1} / ${vocabulary.length}"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    setState(() {
                      index =
                          (index - 1 + vocabulary.length) % vocabulary.length;
                      showTranslation = false;
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: () {
                    setState(() {
                      index = (index + 1) % vocabulary.length;
                      showTranslation = false;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
