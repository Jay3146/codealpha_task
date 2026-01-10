import 'package:flutter/material.dart';

void main() {
  runApp(const QuizzApp());
}

class QuizzApp extends StatelessWidget {
  const QuizzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QUIZZ',
      theme: ThemeData(
        primaryColor: const Color(0xFF163A5F),
        scaffoldBackgroundColor: const Color(0xFFF2F4F7),
        splashFactory: NoSplash.splashFactory, 
        highlightColor: Colors.transparent,
      ),
      home: const FlashcardScreen(),
    );
  }
}

class Flashcard {
  String question;
  String answer;

  Flashcard(this.question, this.answer);
}

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  final List<Flashcard> flashcards = [
    Flashcard("What is Android?", "Android is an open-source OS by Google."),
    Flashcard("What is Kotlin?", "Kotlin is used for Android development."),
    Flashcard("What is Flutter?", "Flutter builds Android & iOS apps."),
  ];

  int currentIndex = 0;
  bool showAnswer = false;

  void nextCard() {
    setState(() {
      currentIndex = (currentIndex + 1) % flashcards.length;
      showAnswer = false;
    });
  }

  void prevCard() {
    setState(() {
      currentIndex =
          (currentIndex - 1 + flashcards.length) % flashcards.length;
      showAnswer = false;
    });
  }

  void showAddEditDialog({bool isEdit = false}) {
    final questionController = TextEditingController(
      text: isEdit ? flashcards[currentIndex].question : '',
    );
    final answerController = TextEditingController(
      text: isEdit ? flashcards[currentIndex].answer : '',
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isEdit ? "Edit Flashcard" : "Add Flashcard"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(labelText: "Question"),
            ),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(labelText: "Answer"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final q = questionController.text.trim();
              final a = answerController.text.trim();
              if (q.isEmpty || a.isEmpty) return;

              setState(() {
                if (isEdit) {
                  flashcards[currentIndex] = Flashcard(q, a);
                } else {
                  flashcards.add(Flashcard(q, a));
                  currentIndex = flashcards.length - 1;
                }
                showAnswer = false;
              });

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void deleteCard() {
    if (flashcards.isEmpty) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Flashcard"),
        content: const Text("Are you sure you want to delete this flashcard?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                flashcards.removeAt(currentIndex);
                if (currentIndex > 0) currentIndex--;
                showAnswer = false;
              });
              Navigator.pop(context);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final card = flashcards[currentIndex];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF163A5F),
        title: const Text(
          "QUIZZ",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            iconSize: 32,
            onPressed: () => showAddEditDialog(),
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            iconSize: 32,
            onPressed: () => showAddEditDialog(isEdit: true),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            iconSize: 32,
            onPressed: deleteCard,
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                color: const Color(0xFFFFF7E6),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          showAnswer ? card.answer : card.question,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F3B5C),
                          ),
                        ),
                        const SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              showAnswer = !showAnswer;
                            });
                          },
                          child: Text(
                            showAnswer ? "SHOW QUESTION" : "SHOW ANSWER",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Text(
            "${currentIndex + 1} / ${flashcards.length}",
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                iconSize: 56,
                icon: const Icon(Icons.arrow_back_ios),
                onPressed: prevCard,
              ),
              IconButton(
                iconSize: 56,
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: nextCard,
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
