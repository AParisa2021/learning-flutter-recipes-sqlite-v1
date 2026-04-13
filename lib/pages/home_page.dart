import 'package:flutter/material.dart';
import '../style.dart';

class HomePage extends StatefulWidget {
  final String name;

  const HomePage({super.key, required this.name});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedLanguage = "DE";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyle.backgroundColor,

      appBar: AppBar(
  title: const Text(
    "What can I cook",
    style: TextStyle(fontSize: 22, color: Colors.white),
  ),

  backgroundColor: AppStyle.primaryColor,
  centerTitle: true,

  toolbarHeight: 70, // 🔥 wichtiger Fix

  leading: AppStyle.hamburgerMenu(
    context: context,
    menuItems: [
      const PopupMenuItem(
        value: 'Einstellungen',
        child: Text('Einstellungen'),
      ),
      const PopupMenuItem(value: 'Drink', child: Text('Drink')),
      const PopupMenuItem(value: 'Andere', child: Text('Andere')),
    ],
  ),
    // RECHTS (Dropdown)
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 10),
        child: Tooltip(
          message: "Sprache auswählen",   //Hover Text
          child: Semantics(
            label: "Sprache auswählen",   //Screenreader
            button: true,  
            child: DropdownButton<String>(
              value: selectedLanguage,
              underline: const SizedBox(),
              isDense: true,
              dropdownColor: AppStyle.primaryColor,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),

              iconEnabledColor: Colors.white,

              items: const [
                DropdownMenuItem(value: "DE", child: Text("DE")),
                DropdownMenuItem(value: "EN", child: Text("EN")),
                DropdownMenuItem(value: "ES", child: Text("ES")),
              ],

              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedLanguage = value;
                  });
                }
              },
            ),
          ),
        ),
      ),
    ],
  ),

      body:Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),     
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hallo, ${widget.name}!",
                  style: TextStyle(
                    color: AppStyle.textColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                )        
              ],
            ),          
          ),
        ),
      ),
    );
  }
}