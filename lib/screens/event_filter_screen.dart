import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';
import '../widgets/event_card.dart';

class EventFilterScreen extends StatefulWidget {
  const EventFilterScreen({super.key});

  @override
  State<EventFilterScreen> createState() => _EventFilterScreenState();
}

class _EventFilterScreenState extends State<EventFilterScreen> {
  String? selectedType;
  bool showOnlineOnly = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    eventProvider.fetchEvents().whenComplete(() {
      setState(() => isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final eventProvider = Provider.of<EventProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Filter Events')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedType,
                    decoration: const InputDecoration(labelText: 'Type'),
                    items: ['conference', 'workshop', 'meetup']
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (v) async {
                      setState(() => selectedType = v);
                      await eventProvider.fetchFilteredEvents(
                        type: selectedType,
                        onlineOnly: showOnlineOnly,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  children: [
                    const Text('Online Only'),
                    Switch(
                      value: showOnlineOnly,
                      onChanged: (val) async {
                        setState(() => showOnlineOnly = val);
                        await eventProvider.fetchFilteredEvents(
                          type: selectedType,
                          onlineOnly: showOnlineOnly,
                        );
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : eventProvider.events.isEmpty
                    ? const Center(child: Text('No events found.'))
                    : ListView.builder(
                        itemCount: eventProvider.events.length,
                        itemBuilder: (context, index) =>
                            EventCard(event: eventProvider.events[index]),
                      ),
          ),
        ],
      ),
    );
  }
}
