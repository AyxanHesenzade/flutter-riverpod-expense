import 'package:flutter/material.dart';

import '../models/expense.dart';

/// A plain StatelessWidget: it does not need providers, it just shows data.
class ExpenseTile extends StatelessWidget {
  const ExpenseTile({super.key, required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    final d = expense.date;
    return ListTile(
      leading: CircleAvatar(child: Text(expense.category.label[0])),
      title: Text(expense.title),
      subtitle:
          Text('${expense.category.label} - ${d.day}.${d.month}.${d.year}'),
      trailing: Text('\$${expense.amount.toStringAsFixed(2)}'),
    );
  }
}
