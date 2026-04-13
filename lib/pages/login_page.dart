import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/user.dart';
import '../services/user_service.dart';
import '../style.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController nameController = TextEditingController();
  String savedName = "";
  late UserService userService;

  @override
  void initState() {
    super.initState();
    initDb();
  }

  Future<void> initDb() async {
    final databasePath = await getDatabasesPath();
    final path = p.join(databasePath, 'app.db');

    final db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS user(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT
          )
        ''');
      },
    );

    userService = UserService(db);
    await loadUser();
  }

  Future<void> loadUser() async {
    final user = await userService.loadUser();
    
      setState(() {
        savedName = user?.name ?? "";
        nameController.text = savedName;
      });
    }
  
  Future<void> deleteName() async {
    await userService.deleteUser();

    setState(() {
      savedName = "";
      nameController.clear();
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Name gelöscht")));
  }

  Future<void> saveName() async {
    final name = nameController.text;

    if (name.isNotEmpty) {
      await userService.saveUser(name);
      await loadUser();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage(name: name)),
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Name gespeichert!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyle.backgroundColor,

      appBar: AppBar(
        title: const Text("Login", style: TextStyle(fontSize: 22)),
        backgroundColor: AppStyle.primaryColor,
        centerTitle: true,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
          
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppStyle.label(
                  "Gespeicherter Name: $savedName",
                  fontSize: 20,
                ),

                const SizedBox(height: 20),

                AppStyle.label("Dein Name", fontSize: 16),

                const SizedBox(height: 8),

                AppStyle.textField(nameController),

                const SizedBox(height: 20),

                AppStyle.button("Speichern", saveName),

                const SizedBox(height: 10),

                AppStyle.button("Löschen", deleteName),

                const SizedBox(height: 40),

                AppStyle.label(
                  "Diese App setzt Barrierefreiheit um.",
                  fontSize: 14,
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),      
    );
  }
}
