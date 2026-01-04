class Event {
  String id;
  String title;
  String type;
  int maxAttendees;
  DateTime date;
  bool isOnline;
  List<String>? tags;
  Map<String, dynamic>? details;
  String organizerId;
  String organizerName;

  Event({
    required this.id,
    required this.title,
    required this.type,
    required this.maxAttendees,
    required this.date,
    required this.isOnline,
    this.tags,
    this.details,
    required this.organizerId,
    required this.organizerName,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    final organizer = json['organizer'];

    return Event(
      id: json['_id'],
      title: json['title'],
      type: json['type'],
      maxAttendees: json['maxAttendees'] ?? 0,
      date: DateTime.parse(json['date']),
      isOnline: json['isOnline'] ?? false,
      tags: json['tags'] != null ? List<String>.from(json['tags']) : [],
      details: json['details'],
      organizerId: organizer is Map ? organizer['_id'] : organizer,
      organizerName: organizer is Map ? organizer['name'] ?? 'Unknown' : 'Unknown',
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'type': type,
    'maxAttendees': maxAttendees,
    'date': date.toIso8601String(),
    'isOnline': isOnline,
    'tags': tags,
    'details': details,
    'organizer': organizerId,
  };
}
