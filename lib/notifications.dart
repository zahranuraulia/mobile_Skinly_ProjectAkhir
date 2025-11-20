import 'package:flutter/material.dart';
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("No notifications yet", style: TextStyle(color: const Color.fromARGB(255, 255, 152, 186)),)));
  }
}
