import 'package:flutter/material.dart';

class FundsMonitoringPage extends StatelessWidget {
  const FundsMonitoringPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Funds Monitoring'),
      ),
      body: const Center(
        child: Text('This is the Funds Monitoring page.'),
      ),
    );
  }
}
