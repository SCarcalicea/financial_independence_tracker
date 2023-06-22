import 'package:flutter/material.dart';

SizedBox buildProgressIndicator(String progressPercentage, double financialIndependenceProgress) {
  return SizedBox(
    width: double.infinity,
      child: Column(
        children: [
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: financialIndependenceProgress,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              _calculateProgressColor(financialIndependenceProgress),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Financial Independence Progress: $progressPercentage%',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      ),
  );
}

Color _calculateProgressColor(double progress) {
  if (progress < 0.45) {
    double opacity = (0.45 - progress) * 10;
    return Colors.red.withOpacity(opacity.clamp(0.1, 1.0));
  } else if (progress > 0.55) {
    double opacity = (progress - 0.55) * 10;
    return Colors.green.withOpacity(opacity.clamp(0.1, 1.0));
  } else {
    return Colors.blue;
  }
}


Widget buildFeatureButton(String title, IconData icon, VoidCallback onPressed) {
  return ElevatedButton(
    onPressed: onPressed,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 40),
        const SizedBox(height: 10),
        Text(title, textAlign: TextAlign.center),
      ],
    ),
  );
}