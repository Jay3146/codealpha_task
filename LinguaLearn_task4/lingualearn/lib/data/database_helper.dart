import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'lingualearn.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE learned_words (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            word_index INTEGER,
            language TEXT,
            UNIQUE(word_index, language)
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('DROP TABLE IF EXISTS learned_words');
          await db.execute('''
            CREATE TABLE learned_words (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              word_index INTEGER,
              language TEXT,
              UNIQUE(word_index, language)
            )
          ''');
        }
      },
    );
  }

  Future<void> insertLearnedWord(int index, String language) async {
    final db = await database;
    await db.insert(
      'learned_words',
      {
        'word_index': index,
        'language': language,
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<List<int>> getLearnedWords(String language) async {
    final db = await database;
    final result = await db.query(
      'learned_words',
      where: 'language = ?',
      whereArgs: [language],
    );
    return result.map((e) => e['word_index'] as int).toList();
  }
}
