class Event {
  final String id;
  final String title;
  final String type;
  final int maxAttendees;
  final DateTime date;
  final bool isOnline;
  final List<String> tags;
  final Map<String, dynamic>? details;
  final String organizerId;
  final String organizerName;

  Event({
    required this.id,
    required this.title,
    required this.type,
    required this.maxAttendees,
    required this.date,
    required this.isOnline,
    required this.tags,
    this.details,
    required this.organizerId,
    required this.organizerName,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    final organizer = json['organizer'];

    String resolvedOrganizerId = '';
    String resolvedOrganizerName = 'Unknown';

    if (organizer is Map<String, dynamic>) {
      resolvedOrganizerId = organizer['_id']?.toString() ?? '';
      resolvedOrganizerName = organizer['name']?.toString() ?? 'Unknown';
    } else if (organizer is String) {
      resolvedOrganizerId = organizer;
    }

    return Event(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      maxAttendees: json['maxAttendees'] ?? 0,
      date: DateTime.parse(json['date']),
      isOnline: json['isOnline'] ?? false,
      tags: json['tags'] != null
          ? List<String>.from(json['tags'])
          : [],
      details: json['details'],
      organizerId: resolvedOrganizerId,
      organizerName: resolvedOrganizerName,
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
