class FinancialTransaction {
  String? id;
  final String title;
  final double amount;
  final DateTime date;
  final TransactionType type;

  FinancialTransaction({
    this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
  });

  factory FinancialTransaction.fromFirestore(Map<String, dynamic> data) {
    return FinancialTransaction(
      id: data['id'],
      title: data['title'],
      amount: data['amount'],
      date: data['date'].toDate(),
      type: TransactionType.values[data['type']],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'date': date,
      'type': type.index,
    };
  }
}

enum TransactionType {
  income,
  expense,
}