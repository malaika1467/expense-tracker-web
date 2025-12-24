 import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import 'package:intl/intl.dart';

class ExpenseCard extends StatelessWidget {
  final Expense expense;

  const ExpenseCard({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(expense.title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        subtitle: Text('${expense.category} - ${DateFormat('dd MMM yyyy').format(expense.date)}'),
        trailing: Text(
          "Rs ${expense.amount.toStringAsFixed(2)}",
          style: TextStyle(fontSize: 16, color: Colors.green.shade700),
        ),
      ),
    );
  }
}
