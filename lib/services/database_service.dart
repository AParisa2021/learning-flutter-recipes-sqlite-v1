import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user.dart'; // User importieren

class DatabaseService {
  static Database? _db; // kann null sein

  // Getter für die Datenbank
  //Future<Database> = kein Array, sondern ein Wert in der Zukunft
  static Future<Database> get database async {
    if (_db != null) return _db!; // wenn DB schon offen, return
//getDatabasesPath() → Wo wird die DB gespeichert
    final path = join(await getDatabasesPath(), 'recipes.db');
//openDatabase() → DB öffnen oder erstellen
    _db = await openDatabase(
      path,
      version: 1,
      //onCreate → wird nur beim ersten Mal ausgeführt
      onCreate: (db, version) async {
        // Tabelle für Rezepte
        await db.execute('''
          CREATE TABLE IF NOT EXISTS recipes (
            id INTEGER PRIMARY KEY, 
            name TEXT,
            cuisine TEXT,
            difficulty TEXT,
            prepTime INTEGER,
            cookTime INTEGER,
            rating REAL, 
            reviewCount INTEGER, 
            ingredients TEXT,
            instructions TEXT
          )
        ''');

        // Tabelle für User
        await db.execute('''
          CREATE TABLE user (
            id INTEGER PRIMARY KEY,
            name TEXT
          )
        ''');
      },
    );

    return _db!;
  }

  // Methode zum Einfügen eines Users
  static Future<void> insertUser(User user) async {
    final db = await DatabaseService.database; // DB öffnen
    await db.insert(
      'user',
      user.toMap(), // User → Map
      conflictAlgorithm: ConflictAlgorithm.replace, // überschreibt bei gleicher ID
    );
  }
}