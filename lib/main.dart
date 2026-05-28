import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

// ================= APP =================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

// ================= DATABASE =================

class DB {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;

    final path = join(await getDatabasesPath(), 'test.db');

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        print("🔥 DB CREATED");

        await db.execute('''
          CREATE TABLE recipes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT
          )
        ''');
      },
    );

    return _db!;
  }
}

// ================= UI =================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final controller = TextEditingController();
  List<Map<String, dynamic>> recipes = [];

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  // LOAD
  Future<void> loadRecipes() async {
    final db = await DB.database;
    final data = await db.query('recipes');

    setState(() {
      recipes = data;
    });
  }

  // INSERT
  Future<void> addRecipe() async {
    if (controller.text.isEmpty) return;

    final db = await DB.database;

    await db.insert('recipes', {
      'name': controller.text,
    });

    controller.clear();
    await loadRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SQLite Test App")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // INPUT
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Rezept eingeben",
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: addRecipe,
              child: const Text("Speichern"),
            ),

            const SizedBox(height: 20),

            // LISTE
            Expanded(
              child: ListView.builder(
                itemCount: recipes.length,
                itemBuilder: (context, index) {
                  final r = recipes[index];

                  return ListTile(
                    leading: Text("${r['id']}"),
                    title: Text(r['name']),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}