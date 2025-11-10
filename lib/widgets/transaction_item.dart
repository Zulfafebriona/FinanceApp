import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/transaction.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItem({super.key, required this.transaction});

  // 🔹 Tentukan ikon berdasarkan kategori
  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Health':
        return Icons.health_and_safety_rounded;
      case 'Travel':
        return Icons.flight_takeoff_rounded;
      case 'Food':
        return Icons.fastfood_rounded;
      case 'Event':
        return Icons.event_available_rounded;
      case 'Movies':
        return Icons.movie_rounded;
      case 'Shop':
        return Icons.shopping_bag_rounded;
      case 'Savings':
        return Icons.savings_rounded;
      case 'Income':
        return Icons.attach_money_rounded;
      default:
        return Icons.receipt_long_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = transaction.amount.startsWith('-');
    final icon = _getIconForCategory(transaction.category);

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundColor:
              isExpense ? Colors.red.shade50 : Colors.green.shade50,
          child: Icon(
            icon,
            color: isExpense ? Colors.red.shade400 : Colors.green.shade600,
            size: 24,
          ),
        ),
        title: Text(
          transaction.title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          transaction.category,
          style: TextStyle(color: Colors.grey.shade600),
        ),
        trailing: Text(
          transaction.amount,
          style: TextStyle(
            color: isExpense ? Colors.red.shade600 : Colors.green.shade700,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    )
        
        .animate()
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.1, curve: Curves.easeOut);
  }
}
