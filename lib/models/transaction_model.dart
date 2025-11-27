class TransactionModel {
  final String merchant;
  final double amount;
  final DateTime date;
  final bool isExpense;

  TransactionModel({
    required this.merchant,
    required this.amount,
    required this.date,
    this.isExpense = true,
  });
}
