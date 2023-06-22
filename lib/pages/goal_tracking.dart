import 'package:flutter/material.dart';

class GoalTrackingPage extends StatelessWidget {
  const GoalTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Goal Tracking'),
      ),
      body: const Center(
        child: Text('This is the Goal Tracking page'),
      ),
    );
  }
}