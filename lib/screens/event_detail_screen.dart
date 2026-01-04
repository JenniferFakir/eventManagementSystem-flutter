import 'package:event_management_system/screens/create_event_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/event.dart';

class EventDetailScreen extends StatefulWidget {
  final Event event;

  const EventDetailScreen({super.key, required this.event});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  late Event event;

  @override
  void initState() {
    super.initState();
    event = widget.event;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(event.title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final updatedEvent = await Navigator.push<Event>(
                context,
                MaterialPageRoute(
                  builder: (_) => CreateEventScreen(event: event),
                ),
              );

              if (updatedEvent != null) {
                setState(() {
                  event = updatedEvent;
                });
              }
            },
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        color: const Color(0xFFF5F7FA),
        child: ListView(
          children: [
            _infoCard(
              children: [
                _infoRow(Icons.category_outlined, 'Type', event.type),
                _infoRow(
                  Icons.people_outline,
                  'Max Attendees',
                  event.maxAttendees.toString(),
                ),
                _infoRow(
                  Icons.calendar_today_outlined,
                  'Date',
                  DateFormat.yMMMMd().format(event.date),
                ),
                _infoRow(
                  Icons.wifi_outlined,
                  'Online',
                  event.isOnline ? 'Yes' : 'No',
                  valueColor: event.isOnline ? Colors.green : Colors.grey,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _infoCard(
              children: [
                _infoRow(
                  Icons.person_outline,
                  'Organizer',
                  event.organizerName,
                ),
              ],
            ),
            if (event.tags != null && event.tags!.isNotEmpty) ...[
              const SizedBox(height: 16),
              _sectionTitle('Tags'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: event.tags!
                    .map(
                      (t) => Chip(
                        label: Text(t),
                        backgroundColor:
                            const Color(0xFF4B59F5).withOpacity(0.1),
                        labelStyle: const TextStyle(
                          color: Color(0xFF4B59F5),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
            if (event.details != null) ...[
              const SizedBox(height: 16),
              _sectionTitle('Details'),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  event.details!.entries
                      .map((e) => '${e.key}: ${e.value}')
                      .join('\n'),
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _infoCard({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _infoRow(
    IconData icon,
    String label,
    String value, {
    Color valueColor = Colors.black87,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.grey),
          const SizedBox(width: 12),
          Text(
            '$label:',
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style:
            const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
