import 'package:flutter/material.dart';

class OrganizationalChartsPage extends StatelessWidget {
  const OrganizationalChartsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Organizational Charts'),
      ),
      body: const Center(
        child: Text('This is the Organizational Charts page.'),
      ),
    );
  }
}
