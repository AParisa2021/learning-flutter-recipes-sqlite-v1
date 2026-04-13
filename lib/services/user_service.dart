import 'package:sqflite/sqflite.dart';
import '../models/user.dart';

class UserService {
  final Database db;

  UserService(this.db);

//Wenn id = 1 NICHT existiert → INSERT Wenn id = 1 existiert → REPLACE (= UPDATE)
//DELETE alter Datensatz INSERT neuer Datensatz
  User user = User();
  // Insert or Update
  Future<void> saveUser(String name) async {
    await db.rawInsert('INSERT OR REPLACE INTO user(id, name) VALUES(?, ?)', 
    [user.id ?? 1, name]); // wenn user.id null → 1
  }

  // READ / SELECT
  Future<User?> loadUser() async {
    //Zu Beginn ist user.id null → SQL wird ungültig. Lösung: Platzhalter mit Default-ID
    final result = await db.rawQuery('SELECT * FROM user WHERE id = ?', [user.id ?? 1]);

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }
    return null;
  }

  // DELETE
  Future<void> deleteUser() async {
    await db.rawDelete('DELETE FROM user WHERE id = ?', [user.id ?? 1]);
  }
}
