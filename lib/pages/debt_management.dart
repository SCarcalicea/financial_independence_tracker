import 'package:flutter/material.dart';

class DebtManagementPage extends StatelessWidget {
  const DebtManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Debt Management'),
      ),
      body: const Center(
        child: Text('This is the Debt Management page'),
      ),
    );
  }
}