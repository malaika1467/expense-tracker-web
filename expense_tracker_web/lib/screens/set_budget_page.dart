 import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Firebase import
import '../models/budget_provider.dart';

class SetBudgetPage extends StatelessWidget {
  final TextEditingController budgetController = TextEditingController();

  SetBudgetPage({super.key});

  void saveBudget(BuildContext context, double amount) async {
    final budgetProvider = Provider.of<BudgetProvider>(context, listen: false);

    // 1️⃣ Save in Provider (for UI)
    budgetProvider.setBudget(amount);

    // 2️⃣ Save in Firestore
    try {
      // Document id "monthly_budget" use kar rahe hain
      await FirebaseFirestore.instance
          .collection('budgets')
          .doc('monthly_budget')
          .set({'amount': amount});

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Monthly budget set: Rs $amount')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving budget: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Set Budget',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          TextField(
            controller: budgetController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Enter Monthly Budget (PKR)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 197, 218, 248),
              minimumSize: const Size(double.infinity, 50),
            ),
            onPressed: () {
              double? amount = double.tryParse(budgetController.text);
              if (amount != null) {
                saveBudget(context, amount);
                budgetController.clear();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Enter a valid amount')),
                );
              }
            },
            child: const Text('Save Budget'),
          ),
        ],
      ),
    );
  }
}
