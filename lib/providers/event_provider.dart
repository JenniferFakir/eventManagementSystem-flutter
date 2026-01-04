import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/api_service.dart';

class EventProvider with ChangeNotifier {
  List<Event> _events = [];
  List<Event> get events => _events;

  Future<List<Event>> fetchEvents() async {
    _events = await ApiService.getEvents();
    notifyListeners();
    return _events;
  }

  Future<void> fetchEventsByType(String type) async {
    _events = await ApiService.getEventsByType(type);
    notifyListeners();
  }

  Future<void> fetchOnlineEvents() async {
    _events = await ApiService.getOnlineEvents();
    notifyListeners();
  }

  Future<void> addEvent(Map<String, dynamic> eventData) async {
    final newEvent = await ApiService.createEvent(eventData);
    _events.add(newEvent);
    notifyListeners();
  }

  Future<Event> updateEvent(String id, Map<String, dynamic> eventData) async {
    final updatedEvent = await ApiService.updateEvent(id, eventData);

    final index = _events.indexWhere((e) => e.id == id);
    if (index != -1) {
      _events[index] = updatedEvent;
      notifyListeners();
    }

    return updatedEvent;
  }


  Future<void> deleteEvent(String id) async {
    await ApiService.deleteEvent(id);
    _events.removeWhere((e) => e.id == id);
    notifyListeners();
  }


  Future<void> fetchFilteredEvents({String? type, bool onlineOnly = false}) async {
    List<Event> fetched = [];

    if (type != null && onlineOnly) {
      // Fetch by type first
      final typeEvents = await ApiService.getEventsByType(type);
      // Filter locally by online
      fetched = typeEvents.where((e) => e.isOnline).toList();
    } else if (type != null) {
      fetched = await ApiService.getEventsByType(type);
    } else if (onlineOnly) {
      fetched = await ApiService.getOnlineEvents();
    } else {
      fetched = await ApiService.getEvents();
    }

    _events = fetched;
    notifyListeners();
  }


}
