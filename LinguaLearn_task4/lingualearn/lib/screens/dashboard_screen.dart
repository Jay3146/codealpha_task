import 'package:flutter/material.dart';
import 'flashcard_screen.dart';
import 'quiz_screen.dart';
import 'progress_screen.dart';

class DashboardScreen extends StatelessWidget {
  final String language;
  const DashboardScreen({super.key, required this.language});

  Widget dashboardCard(
      BuildContext context, String text, IconData icon, Color color, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 30),
            const SizedBox(width: 16),
            Text(
              text,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("$language Learning")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            dashboardCard(
              context,
              "Learn",
              Icons.menu_book,
              const Color(0xFFB9F6CA),
              FlashcardScreen(language: language),
            ),
            dashboardCard(
              context,
              "Quiz",
              Icons.quiz,
              const Color(0xFFE1BEE7),
              QuizScreen(language: language),
            ),
            dashboardCard(
              context,
              "Progress",
              Icons.bar_chart,
              const Color(0xFFFFE0B2),
              ProgressScreen(language: language),
            ),
          ],
        ),
      ),
    );
  }
}
