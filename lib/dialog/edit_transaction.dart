import 'package:flutter/material.dart';

import '../entity/transaction.dart';

class EditTransactionDialog extends StatefulWidget {
  final FinancialTransaction transaction;
  final Function(FinancialTransaction) onTransactionUpdated;
  final Function() onTransactionDeleted;

  const EditTransactionDialog({super.key,
    required this.transaction,
    required this.onTransactionUpdated,
    required this.onTransactionDeleted,
  });

  @override
  State<EditTransactionDialog> createState() => _EditTransactionDialogState();
}

class _EditTransactionDialogState extends State<EditTransactionDialog> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  TransactionType selectedType = TransactionType.expense;

  @override
  void initState() {
    super.initState();
    titleController.text = widget.transaction.title;
    amountController.text = widget.transaction.amount.toString();
    selectedType = widget.transaction.type;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Transaction'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          TextField(
            controller: amountController,
            decoration: const InputDecoration(labelText: 'Amount'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          DropdownButton<TransactionType>(
            value: selectedType,
            onChanged: (TransactionType? newValue) {
              if (newValue != null) {
                setState(() {
                  selectedType = newValue;
                });
              }
            },
            items: TransactionType.values.map<DropdownMenuItem<TransactionType>>(
                  (TransactionType value) {
                return DropdownMenuItem<TransactionType>(
                  value: value,
                  child: Text(value == TransactionType.income ? 'Income' : 'Expense'),
                );
              },
            ).toList(),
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

            if (title.isNotEmpty && amount > 0) {
              FinancialTransaction updatedTransaction = FinancialTransaction(
                id: widget.transaction.id,
                title: title,
                amount: amount,
                date: widget.transaction.date,
                type: selectedType,
              );

              widget.onTransactionUpdated(updatedTransaction);

              Navigator.pop(context);
            }
          },
          child: const Text('Update'),
        ),
        TextButton(
          onPressed: () {
            widget.onTransactionDeleted();
            Navigator.pop(context);
          },
          child: const Text('Delete'),
        ),
      ],
    );
  }
}