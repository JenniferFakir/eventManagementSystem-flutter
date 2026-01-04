import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user.dart';
import '../providers/user_provider.dart';

class UserCard extends StatelessWidget {
  final User user;
  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, _) {
        final updatedUser =
            userProvider.users.firstWhere((u) => u.id == user.id);

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor:
                  updatedUser.isActive ? Colors.green : Colors.grey,
              child: Text(updatedUser.name[0].toUpperCase()),
            ),
            title: Text(updatedUser.name),
            subtitle: Text(updatedUser.email),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    updatedUser.isActive
                        ? Icons.block
                        : Icons.check_circle,
                  ),
                  color:
                      updatedUser.isActive ? Colors.red : Colors.green,
                  tooltip: updatedUser.isActive
                      ? 'Deactivate'
                      : 'Activate',
                  onPressed: () =>
                      userProvider.toggleActive(updatedUser.id),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () =>
                      userProvider.deleteUser(updatedUser.id),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
