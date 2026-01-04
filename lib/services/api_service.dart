import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/event.dart';

class ApiService {
  static const String baseUrl = "http://10.0.2.2:5000"; // Change to your backend URL

  // USERS
  static Future<List<User>> getUsers() async {
    final res = await http.get(Uri.parse('$baseUrl/users'));
    final data = jsonDecode(res.body)['data'] as List;
    return data.map((e) => User.fromJson(e)).toList();
  }

  static Future<User> createUser(Map<String, dynamic> userData) async {
    final res = await http.post(
      Uri.parse('$baseUrl/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(userData),
    );
    return User.fromJson(jsonDecode(res.body)['data']);
  }

  static Future<User> updateUser(String id, Map<String, dynamic> userData) async {
    final res = await http.put(
      Uri.parse('$baseUrl/users/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(userData),
    );
    return User.fromJson(jsonDecode(res.body)['data']);
  }

  static Future<void> deleteUser(String id) async {
    await http.delete(Uri.parse('$baseUrl/users/$id'));
  }

  static Future<void> setUserInactive(String id) async {
    await http.patch(Uri.parse('$baseUrl/users/$id/inactive'));
  }

  static Future<void> setUserActive(String id) async {
    await http.patch(Uri.parse('$baseUrl/users/$id/active'));
  }

  static Future<User> getUserByEmail(String email) async {
    final res = await http.get(Uri.parse('$baseUrl/users/email/$email'));
    return User.fromJson(jsonDecode(res.body)['data']);
  }

  // EVENTS
  static Future<List<Event>> getEvents() async {
    final res = await http.get(Uri.parse('$baseUrl/events'));
    final data = jsonDecode(res.body)['data'] as List;
    return data.map((e) => Event.fromJson(e)).toList();
  }

  static Future<List<Event>> getEventsByType(String type) async {
    final res = await http.get(Uri.parse('$baseUrl/events/type/$type'));
    final data = jsonDecode(res.body)['data'] as List;
    return data.map((e) => Event.fromJson(e)).toList();
  }

  static Future<List<Event>> getOnlineEvents() async {
    final res = await http.get(Uri.parse('$baseUrl/events/online'));
    final data = jsonDecode(res.body)['data'] as List;
    return data.map((e) => Event.fromJson(e)).toList();
  }

  static Future<Event> createEvent(Map<String, dynamic> eventData) async {
    final res = await http.post(
      Uri.parse('$baseUrl/events'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(eventData),
    );
    return Event.fromJson(jsonDecode(res.body)['data']);
  }

  static Future<Event> updateEvent(String id, Map<String, dynamic> eventData) async {
    final res = await http.put(
      Uri.parse('$baseUrl/events/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(eventData),
    );
    return Event.fromJson(jsonDecode(res.body)['data']);
  }

  static Future<void> deleteEvent(String id) async {
    await http.delete(Uri.parse('$baseUrl/events/$id'));
  }

}
