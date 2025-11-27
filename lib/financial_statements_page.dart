import 'package:flutter/material.dart';

class FinancialStatementsPage extends StatelessWidget {
  const FinancialStatementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Semestral Financial Statements'),
      ),
      body: const Center(
        child: Text('This is the Semestral Financial Statements page.'),
      ),
    );
  }
}
