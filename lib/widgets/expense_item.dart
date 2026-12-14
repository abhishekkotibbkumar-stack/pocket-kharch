import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseItem extends StatelessWidget {
  const ExpenseItem(this.expense, {super.key});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    IconData categoryIcon;
    switch (expense.category) {
      case Category.food:
        categoryIcon = Icons.fastfood;
        break;
      case Category.travel:
        categoryIcon = Icons.flight_takeoff;
        break;
      case Category.leisure:
        categoryIcon = Icons.movie;
        break;
      case Category.work:
        categoryIcon = Icons.work;
        break;
      case Category.shopping:
        categoryIcon = Icons.shopping_bag;
        break;
    }

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              expense.title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('₹${expense.amount.toStringAsFixed(2)}'),
                Row(
                  children: [
                    Icon(categoryIcon, size: 18),
                    const SizedBox(width: 4),
                    Text(expense.formattedDate),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
