import 'package:flutter/material.dart';

import '../util/widgets_util.dart';
import 'debt_management.dart';
import 'goal_tracking.dart';
import 'income_expense.dart';
import 'investment_tracking.dart';

class HomePage extends StatelessWidget {
  final double? financialIndependenceProgress; // Progress value between 0 and 1

  const HomePage({Key? key, required this.financialIndependenceProgress}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final progressPercentage = (financialIndependenceProgress! * 100).toStringAsFixed(1);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Tracker'),
      ),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),
            const Text(
              'Welcome to Financial Tracker!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                children: [
                  buildFeatureButton(
                    'Income and Expenses',
                    Icons.trending_up,
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => IncomeExpensePage(
                                financialIndependenceProgress: financialIndependenceProgress!)
                        ),
                      );
                    },
                  ),
                  buildFeatureButton(
                    'Net Worth',
                    Icons.star,
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const GoalTrackingPage()),
                      );
                    },
                  ),
                  buildFeatureButton(
                    'Investment Tracking',
                    Icons.show_chart,
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const InvestmentTrackingPage()),
                      );
                    },
                  ),
                  buildFeatureButton(
                    'Debt Management',
                    Icons.attach_money,
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DebtManagementPage()),
                      );
                    },
                  ),
                ],
              ),
            ),
            buildProgressIndicator(progressPercentage, financialIndependenceProgress!),
          ],
        ),
      ),
    );
  }
}