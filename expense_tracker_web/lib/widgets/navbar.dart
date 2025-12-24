 import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  final Function(int) onTap;
  final int selectedIndex;

  const Navbar({super.key, required this.onTap, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue.shade900),
            child: const Text(
              'Expense Tracker',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            title: const Text('Dashboard'),
            selected: selectedIndex == 0,
            onTap: () => onTap(0),
          ),
          ListTile(
            title: const Text('Set Budget'),
            selected: selectedIndex == 1,
            onTap: () => onTap(1),
          ),
          ListTile(
            title: const Text('Expense Report'),
            selected: selectedIndex == 2,
            onTap: () => onTap(2),
          ),
          ListTile(
            title: const Text('Add Expense'),
            selected: selectedIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}
