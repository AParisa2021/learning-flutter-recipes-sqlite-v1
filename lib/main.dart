import 'package:flutter/material.dart';
import 'package:recipes_app_sqlite/style.dart';
import 'pages/login_page.dart'; 

//main: ist für Theme, Routing, App Struktur
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'What Can I Cook',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: AppStyle.backgroundColor,
      ),
      //   elevatedButtonTheme: ElevatedButtonThemeData(
      //     style: ElevatedButton.styleFrom(
      //       backgroundColor: AppStyle.primaryColor,
      //       padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      //       //minimumSize: const Size(double.infinity, 50), // volle Breite + Höhe
      //     ),
      //   ),
      //   inputDecorationTheme: InputDecorationTheme(
      //     filled: true,
      //     fillColor: Colors.white,
      //     border: OutlineInputBorder(),
      //   ),
      // ),
      home: const LoginPage(), // <-- hier starten wir unsere LoginPage
    );
  }
}