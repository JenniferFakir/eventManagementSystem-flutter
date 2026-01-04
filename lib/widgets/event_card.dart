import 'package:event_management_system/screens/event_detail_screen.dart';
import 'package:flutter/material.dart';
import '../models/event.dart';
import 'package:intl/intl.dart';

class EventCard extends StatelessWidget {
  final Event event;
  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EventDetailScreen(event: event),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: ListTile(
          title: Text(event.title),
          subtitle: Text(
            '${event.type} • ${DateFormat.yMMMd().format(event.date)} • Organizer: ${event.organizerName}',
          ),
          trailing: event.isOnline
              ? const Icon(Icons.online_prediction, color: Colors.green)
              : null,
        ),
      ),
    );

  }
}
