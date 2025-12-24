 import 'package:flutter/material.dart';
import 'expense_model.dart';

class BudgetProvider extends ChangeNotifier {
  double _monthlyBudget = 0;
  final List<Expense> _expenses = [];

  double get monthlyBudget => _monthlyBudget;
  List<Expense> get expenses => _expenses;

  double get totalExpense =>
      _expenses.fold(0, (sum, item) => sum + item.amount);

  void setBudget(double amount) {
    _monthlyBudget = amount;
    notifyListeners();
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    notifyListeners();
  }

  // ✅ Firebase se fetched list ko Provider me set karne ke liye
  void setExpensesFromList(List<Map<String, dynamic>> list) {
    _expenses.clear();
    _expenses.addAll(list.map((item) => Expense(
          title: item['title'],
          amount: item['amount'],
          category: item['category'],
          date: item['date'],
        )));
    notifyListeners();
  }
}
