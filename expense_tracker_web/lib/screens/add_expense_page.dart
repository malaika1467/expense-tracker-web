 import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Firebase import
import '../models/budget_provider.dart';
import '../models/expense_model.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  _AddExpensePageState createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  String selectedCategory = 'Food';
  List<String> categories = ['Food', 'Transport', 'Bills', 'Shopping', 'Other'];

  void saveExpense(BuildContext context) async {
    final budgetProvider = Provider.of<BudgetProvider>(context, listen: false);
    String title = titleController.text;
    double? amount = double.tryParse(amountController.text);

    if (title.isEmpty || amount == null || selectedCategory.isEmpty) {
      Fluttertoast.showToast(msg: 'Enter valid title, amount & category');
      return;
    }

    // 1️⃣ Save to Provider (for UI)
    budgetProvider.addExpense(
      Expense(
        title: title,
        amount: amount,
        date: DateTime.now(),
        category: selectedCategory,
      ),
    );

    // 2️⃣ Save to Firebase Firestore
    try {
      await FirebaseFirestore.instance.collection('expenses').add({
        'title': title,
        'amount': amount,
        'category': selectedCategory,
        'date': Timestamp.fromDate(DateTime.now()),
      });

      Fluttertoast.showToast(
          msg: 'Expense added: $title - Rs ${amount.toStringAsFixed(2)} ($selectedCategory)');
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error saving to Firebase: $e');
    }

    // Clear inputs
    titleController.clear();
    amountController.clear();
    setState(() {
      selectedCategory = categories[0];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add Expense',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          TextField(
            controller: titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Amount (PKR)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: selectedCategory,
            items: categories
                .map((cat) => DropdownMenuItem(
                      value: cat,
                      child: Text(cat),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() {
                selectedCategory = value!;
              });
            },
            decoration: const InputDecoration(
              labelText: 'Category',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 189, 210, 241),
              minimumSize: const Size(double.infinity, 50),
            ),
            onPressed: () => saveExpense(context),
            child: const Text('Add Expense'),
          ),
        ],
      ),
    );
  }
}
