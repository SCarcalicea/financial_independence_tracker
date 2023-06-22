import 'package:flutter/material.dart';

class InvestmentTrackingPage extends StatelessWidget {
  const InvestmentTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Investment Tracking'),
      ),
      body: const Center(
        child: Text('This is the Investment Tracking page'),
      ),
    );
  }
}