 import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/budget_provider.dart';
import '../widgets/expense_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  double monthlyBudget = 0;
  List<Map<String, dynamic>> expenses = [];

  @override
  void initState() {
    super.initState();
    fetchBudget();
    fetchExpenses();
  }

  // Firestore se monthly budget fetch
  Future<void> fetchBudget() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('budgets')
          .doc('monthly_budget')
          .get();

      if (doc.exists && doc.data() != null) {
        setState(() {
          monthlyBudget = (doc.data()!['amount'] as num).toDouble();
        });

        // Provider me update
        final budgetProvider =
            Provider.of<BudgetProvider>(context, listen: false);
        budgetProvider.setBudget(monthlyBudget);
      }
    } catch (e) {
      debugPrint('Error fetching budget: $e');
    }
  }

  // Firestore se expenses fetch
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

      setState(() {
        expenses = fetchedExpenses;
      });

      // Provider me update
      final budgetProvider =
          Provider.of<BudgetProvider>(context, listen: false);
      budgetProvider.setExpensesFromList(expenses);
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
          const Text('Dashboard',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Card(
            color: Colors.blue.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Monthly Budget',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Rs ${monthlyBudget.toStringAsFixed(2)}',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade900)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total Expenses',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Rs ${totalExpense.toStringAsFixed(2)}',
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Monthly Expenses',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: budgetProvider.expenses.length,
              itemBuilder: (context, index) {
                return ExpenseCard(expense: budgetProvider.expenses[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
