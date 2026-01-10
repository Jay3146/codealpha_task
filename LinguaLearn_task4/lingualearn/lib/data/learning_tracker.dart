import 'database_helper.dart';

class LearningTracker {
  static final Map<String, Set<int>> learnedPerLanguage = {};

  static Future<void> loadFromDB(String language) async {
    final words =
        await DatabaseHelper.instance.getLearnedWords(language);
    learnedPerLanguage[language] = words.toSet();
  }

  static Future<void> markLearned(int index, String language) async {
    learnedPerLanguage.putIfAbsent(language, () => {});
    learnedPerLanguage[language]!.add(index);
    await DatabaseHelper.instance.insertLearnedWord(index, language);
  }

  static int learnedCount(String language) {
    return learnedPerLanguage[language]?.length ?? 0;
  }
}
