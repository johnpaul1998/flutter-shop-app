import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;

  // Dummy users with passwords
  final List<Map<String, String>> _users = [
    {
      'id': '1',
      'email': 'test',
      'password': 'test',
      'name': 'John Test',
    },
  ];

  User? get user => _user;
  bool get isLoggedIn => _user != null;

  bool login(String email, String password) {
    final userMap = _users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );

    if (userMap.isNotEmpty) {
      _user = User(
        id: userMap['id']!,
        email: userMap['email']!,
        name: userMap['name']!,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _user = null;
    notifyListeners();
  }

  void register(String name, String email, String password) {
    _users.add({
      'id': DateTime.now().toString(),
      'email': email,
      'password': password,
      'name': name,
    });
    notifyListeners();
  }
}
