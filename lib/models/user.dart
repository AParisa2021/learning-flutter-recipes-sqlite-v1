class User {
  int? id; // ID kann null sein (wird von SQLite generiert)
  String? name;

  User();

  // Map für SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  // Factory für SELECT-Ergebnisse
  factory User.fromMap(Map<String, dynamic> map) {
    return User()
      ..id = map['id']
      ..name = map['name'];
  }
}