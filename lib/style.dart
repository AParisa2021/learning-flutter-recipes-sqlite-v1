import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path/path.dart';

class AppStyle {
  static const primaryColor = Color.fromARGB(255, 189, 3, 183);
  static const Color backgroundColor = Color.fromARGB(255, 82, 78, 92);
  static const Color textColor = Colors.white;

  //Button Widget
  static Widget button(String text, VoidCallback onPressed) {
    return LayoutBuilder(
      //Baut den Button flexibel je nach Bildschirmgröße
      builder: (context, Constraints) {
        return SizedBox(
          width: double.infinity, //responsive
          child: Semantics(
            //Screenreader
            button: true,
            label: text,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: 16,
                ), //Innenabstand
                minimumSize: const Size(0, 48),
              ),
              child: Text(
                text,
                style: const TextStyle(color: textColor, fontSize: 16),
              ),
            ),
          ),
        );
      },
    );
  }


  //Textfeld Widget
  static Widget textField(
    TextEditingController controller, {
    String label = '',
  }) {
    return Semantics(
      label: label,

      child: TextField(
        controller: controller,

        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,

          border: const OutlineInputBorder(),

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  //Label/Text Widget
  static Widget label(
  String text,
  {
  double fontSize = 20,
}) {
  return Semantics(
    label: text,
    child: Container(
      alignment: Alignment.centerLeft,
      margin: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          color: textColor,
        ),
      ),
    ),
  );
}

  // Hamburger Menü Widget
static Widget hamburgerMenu({
  required BuildContext context,
  required List<PopupMenuEntry<String>> menuItems,
}) {
  return Semantics(
  button: true,
  label: "Menü öffnen",
  child: Padding(
    padding: const EdgeInsets.all(6.0), // 📱 gibt Luft
    child: PopupMenuButton<String>(
      icon: const Icon(
        Icons.menu,
        color: Colors.white,
        size: 34, // 🔥 statt 40 (besser balanciert)
      ),

      onSelected: (value) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Du hast $value gewählt")),
        );
      },

      itemBuilder: (context) => menuItems,
    ),
  ),
);
}
}
