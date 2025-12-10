import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:forum_app/services/auth_service.dart';
import 'package:forum_app/services/notification_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService.logout();
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Home Page ${user!.email}'),

            TextButton(
              onPressed: () async {
                await NotificationService.getFCMToken();
              },
              child: const Text('GET FCM TOKEN'),
            ),
          ],
        ),
      ),
    );
  }
}
