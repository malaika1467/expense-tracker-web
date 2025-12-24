 import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/budget_provider.dart';
import '../models/expense_model.dart';
import '../widgets/expense_card.dart';

class ExpenseReportPage extends StatefulWidget {
  const ExpenseReportPage({super.key});

  @override
  State<ExpenseReportPage> createState() => _ExpenseReportPageState();
}

class _ExpenseReportPageState extends State<ExpenseReportPage> {
  @override
  void initState() {
    super.initState();
    fetchExpenses();
  }

  Future<void> fetchExpenses() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('expenses').get();

      final fetchedExpenses = snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'title': data['title'],
          'amount': (data['amount'] as num).toDouble(),
          'category': data['category'],
          'date': (data['date'] as Timestamp).toDate(),
        };
      }).toList();

      // Provider me update
      final budgetProvider =
          Provider.of<BudgetProvider>(context, listen: false);
      budgetProvider.setExpensesFromList(fetchedExpenses);
    } catch (e) {
      debugPrint('Error fetching expenses: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final budgetProvider = Provider.of<BudgetProvider>(context);
    double totalExpense = budgetProvider.totalExpense;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Expense Report',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text('Total Expenses: Rs ${totalExpense.toStringAsFixed(2)}',
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: budgetProvider.expenses.length,
              itemBuilder: (context, index) {
                Expense exp = budgetProvider.expenses[index];
                return ExpenseCard(expense: exp);
              },
            ),
          ),
        ],
      ),
    );
  }
}
