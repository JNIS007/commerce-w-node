import 'dart:convert';

class User {
  final String id;
  final String email;
  final String password;
  final String address;
  final String name;
  final String type;
  final String token;

  User({
    required this.email,
    required this.password,
    required this.name,
    required this.type,
    required this.token,
    required this.id,
    required this.address,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "email": email,
      "password": password,
      "name": name,
      "type": type,
      "token": token,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['_id'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      name: map['name'] ?? '',
      type: map['type'] ?? '',
      token: map['token'] ?? '',
      address: map['address'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) => User.fromMap(jsonDecode(source));
}
