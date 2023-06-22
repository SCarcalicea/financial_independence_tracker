import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../dialog/edit_transaction.dart';
import '../entity/transaction.dart';
import '../util/widgets_util.dart';

class IncomeExpensePage extends StatefulWidget {
  final double? financialIndependenceProgress;

  const IncomeExpensePage({Key? key, required this.financialIndependenceProgress}) : super(key: key);

  @override
  State<IncomeExpensePage> createState() => _IncomeExpensePageState();
}

class _IncomeExpensePageState extends State<IncomeExpensePage> {
  List<FinancialTransaction> transactions = []; // List to store income and expense transactions
  double totalIncome = 0; // Total income
  double totalExpense = 0; // Total expense
  CollectionReference transactionsCollection = FirebaseFirestore.instance.collection('transactions');

  double get financialIndependenceProgress => widget.financialIndependenceProgress!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Income and Expense Tracker'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: Colors.blue, // Customize with your chosen color scheme
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Income: \$${totalIncome.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Customize with your chosen text color
                    ),
                  ),
                  Text(
                    'Total Expense: \$${totalExpense.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Customize with your chosen text color
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                FinancialTransaction transaction = transactions[index];
                return ListTile(
                  leading: Icon(
                    transaction.type == TransactionType.income ? Icons.arrow_upward : Icons.arrow_downward,
                    color: transaction.type == TransactionType.income
                        ? Colors.green // Customize with your chosen color
                        : Colors.red, // Customize with your chosen color
                  ),
                  title: Text(transaction.title),
                  subtitle: Text(transaction.date.toString()),
                  trailing: Text(
                    transaction.type == TransactionType.income
                        ? '+\$${transaction.amount.toStringAsFixed(2)}'
                        : '-\$${transaction.amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: transaction.type == TransactionType.income
                          ? Colors.green // Customize with your chosen color
                          : Colors.red, // Customize with your chosen color
                    ),
                  ),
                  onTap: () {
                    // Open edit transaction dialog
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return EditTransactionDialog(
                          transaction: transaction,
                          onTransactionUpdated: (FinancialTransaction updatedTransaction) {
                            updateTransaction(updatedTransaction);
                          },
                          onTransactionDeleted: () {
                            deleteTransaction(transaction);
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: ElevatedButton(
              onPressed: () {
                // Show dialog to add a new transaction
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AddTransactionDialog(
                      onTransactionAdded: (FinancialTransaction newTransaction) {
                        setState(() {
                          transactions.add(newTransaction);
                          if (newTransaction.type == TransactionType.income) {
                            totalIncome += newTransaction.amount;
                          } else {
                            totalExpense += newTransaction.amount;
                          }
                        });
                      },
                    );
                  },
                );
              },
              child: const Text('Add Transaction'),
            ),
          ),
          Container(
              padding: const EdgeInsets.all(20.0),
              child: buildProgressIndicator((financialIndependenceProgress * 100).toStringAsFixed(1), financialIndependenceProgress))
        ],
      ),
    );
  }

  Future<void> updateTransaction(FinancialTransaction updatedTransaction) async {
    try {
      await transactionsCollection.doc(updatedTransaction.id).update(updatedTransaction.toMap());
      setState(() {
        // Find the updated transaction in the list and replace it
        int index = transactions.indexWhere((transaction) => transaction.id == updatedTransaction.id);
        if (index != -1) {
          transactions[index] = updatedTransaction;
          calculateTotals();
        }
      });
    } catch (e) {
      print('Failed to update transaction: $e');
    }
  }

  Future<void> deleteTransaction(FinancialTransaction transaction) async {
    try {
      await transactionsCollection.doc(transaction.id).delete();
      setState(() {
        transactions.remove(transaction);
        calculateTotals();
      });
    } catch (e) {
      print('Failed to delete transaction: $e');
    }
  }

  void calculateTotals() {
    totalIncome = 0;
    totalExpense = 0;

    for (FinancialTransaction transaction in transactions) {
      if (transaction.type == TransactionType.income) {
        totalIncome += transaction.amount;
      } else {
        totalExpense += transaction.amount;
      }
    }
  }
}

class AddTransactionDialog extends StatefulWidget {
  final Function(FinancialTransaction) onTransactionAdded;

  const AddTransactionDialog({super.key, required this.onTransactionAdded});

  @override
  State<AddTransactionDialog> createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  TransactionType selectedType = TransactionType.income;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Transaction'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Amount'),
          ),
          const SizedBox(height: 10),
          DropdownButton<TransactionType>(
            value: selectedType,
            onChanged: (TransactionType? newValue) {
              setState(() {
                selectedType = newValue!;
              });
            },
            items: TransactionType.values.map((TransactionType type) {
              return DropdownMenuItem<TransactionType>(
                value: type,
                child: Text(type == TransactionType.income ? 'Income' : 'Expense'),
              );
            }).toList(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            String title = titleController.text.trim();
            double amount = double.tryParse(amountController.text.trim()) ?? 0;
            DateTime date = DateTime.now();

            if (title.isNotEmpty && amount > 0) {
              FinancialTransaction newTransaction = FinancialTransaction(
                title: title,
                amount: amount,
                date: date,
                type: selectedType,
              );

              widget.onTransactionAdded(newTransaction);

              Navigator.pop(context);
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
