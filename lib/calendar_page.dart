import 'package:flutter/material.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar of Activities'),
      ),
      body: const Center(
        child: Text('This is the Calendar of Activities page.'),
      ),
    );
  }
}
