import 'package:event_management_system/models/event.dart';
import 'package:event_management_system/models/user.dart';
import 'package:event_management_system/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';

class CreateEventScreen extends StatefulWidget {
  final Event? event; // null = create, not null = edit

  const CreateEventScreen({super.key, this.event});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _formKey = GlobalKey<FormState>();

  String? title;
  String? type;
  int? maxAttendees;
  DateTime? date;
  bool isOnline = false;

  String? organizerId;
  List<User> users = [];
  User? selectedUser;
  bool loadingUsers = true;

  @override
  void initState() {
    super.initState();
    loadUsers();

    if (widget.event != null) {
      final e = widget.event!;
      title = e.title;
      type = e.type;
      maxAttendees = e.maxAttendees;
      date = e.date;
      isOnline = e.isOnline;
      organizerId = e.organizerId;
    }
  }

  void loadUsers() async {
    users = await ApiService.getUsers();

    if (organizerId != null && users.isNotEmpty) {
      selectedUser = users.firstWhere(
        (u) => u.id == organizerId,
        orElse: () => users.first,
      );
    }

    setState(() => loadingUsers = false);
  }

  @override
  Widget build(BuildContext context) {
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    final isEdit = widget.event != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Event' : 'Create Event'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 2,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        color: const Color(0xFFF5F7FA),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                label: 'Title',
                initialValue: title,
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                onSaved: (v) => title = v,
              ),
              const SizedBox(height: 16),

              _buildDropdown(
                label: 'Type',
                items: ['conference', 'workshop', 'meetup'],
                value: type,
                onChanged: (v) => setState(() => type = v),
                validator: (v) => v == null ? 'Select type' : null,
              ),
              const SizedBox(height: 16),

              _buildTextField(
                label: 'Max Attendees',
                initialValue: maxAttendees?.toString(),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || int.tryParse(v) == null
                    ? 'Invalid number'
                    : null,
                onSaved: (v) => maxAttendees = int.parse(v!),
              ),
              const SizedBox(height: 16),

              // ORGANIZER DROPDOWN
              loadingUsers
                  ? const Center(child: CircularProgressIndicator())
                  : DropdownButtonFormField<User>(
                      value: selectedUser,
                      isExpanded: true,
                      validator: (v) => v == null ? 'Select organizer' : null,
                      decoration: InputDecoration(
                        labelText: 'Organizer',
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),

                      // 👇 What is shown WHEN SELECTED
                      selectedItemBuilder: (context) {
                        return users.map((user) {
                          return Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '${user.name} — ${user.email}',
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          );
                        }).toList();
                      },

                      // 👇 What is shown in the DROPDOWN LIST
                      items: users.map((user) {
                        return DropdownMenuItem<User>(
                          value: user,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                user.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                user.email,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (user) {
                        setState(() {
                          selectedUser = user;
                          organizerId = user!.id;
                        });
                      },
                    ),
              const SizedBox(height: 16),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 2,
                child: SwitchListTile(
                  title: const Text('Online'),
                  value: isOnline,
                  onChanged: (val) => setState(() => isOnline = val),
                ),
              ),
              const SizedBox(height: 16),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 2,
                child: ListTile(
                  title: Text(
                    date != null
                        ? date!.toLocal().toString().split(' ')[0]
                        : 'Select Date',
                  ),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final selectedDate = await showDatePicker(
                      context: context,
                      initialDate: date ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (selectedDate != null) {
                      setState(() => date = selectedDate);
                    }
                  },
                ),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate() && date != null) {
                      _formKey.currentState!.save();

                      final data = {
                        'title': title,
                        'type': type,
                        'maxAttendees': maxAttendees,
                        'date': date!.toIso8601String(),
                        'isOnline': isOnline,
                        'organizer': organizerId,
                      };

                      if (isEdit) {
                        final updatedEvent = await eventProvider.updateEvent(
                          widget.event!.id,
                          data,
                        );

                        if (!mounted) return;
                        Navigator.of(context).pop(updatedEvent);
                      } else {
                        await eventProvider.addEvent(data);

                        if (!mounted) return;
                        Navigator.of(context).pop();
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 106, 117, 245),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                  ),
                  child: Text(
                    isEdit ? 'Update Event' : 'Create Event',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    String? initialValue,
    FormFieldValidator<String>? validator,
    FormFieldSetter<String>? onSaved,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      initialValue: initialValue,
      validator: validator,
      onSaved: onSaved,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required List<String> items,
    required String? value,
    required ValueChanged<String?> onChanged,
    FormFieldValidator<String>? validator,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
