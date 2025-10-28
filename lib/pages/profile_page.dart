import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Color coffeeBrown;
  final Color cream;
  final Color accent;

  const ProfilePage({
    super.key,
    required this.coffeeBrown,
    required this.cream,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          CircleAvatar(
              radius: 48,
              backgroundColor: accent,
              child: const Icon(Icons.person, size: 48)),
          const SizedBox(height: 12),
          const Text('Jane Doe', style: TextStyle(fontSize: 20)),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: accent),
            child: const Text('Edit Profile'),
          )
        ],
      ),
    );
  }
}