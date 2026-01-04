import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class UserProvider with ChangeNotifier {
  List<User> _users = [];
  List<User> get users => _users;

  Future<List<User>> fetchUsers() async {
    _users = await ApiService.getUsers();
    notifyListeners();
    return _users;
  }

  Future<void> addUser(Map<String, dynamic> userData) async {
    final newUser = await ApiService.createUser(userData);
    _users.add(newUser);
    notifyListeners();
  }

  Future<void> updateUser(String id, Map<String, dynamic> userData) async {
    final updatedUser = await ApiService.updateUser(id, userData);
    final index = _users.indexWhere((u) => u.id == id);
    _users[index] = updatedUser;
    notifyListeners();
  }

  Future<void> deleteUser(String id) async {
    await ApiService.deleteUser(id);
    _users.removeWhere((u) => u.id == id);
    notifyListeners();
  }

  // Future<void> setInactive(String id) async {
  //   await ApiService.setUserInactive(id);
  //   final index = _users.indexWhere((u) => u.id == id);
  //   _users[index].isActive = false;
  //   notifyListeners();
  // }

  Future<void> toggleActive(String id) async {
    final index = _users.indexWhere((u) => u.id == id);
    final user = _users[index];

    if (user.isActive) {
      await ApiService.setUserInactive(id);
      user.isActive = false;
    } else {
      await ApiService.setUserActive(id);
      user.isActive = true;
    }

    notifyListeners();
  }

}
