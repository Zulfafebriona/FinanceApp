import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../widgets/atm_card.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';
import '../widgets/grid_menu_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
      TransactionModel('Hospital Check-up', '-Rp250.000', 'Health'),
      TransactionModel('Grab Ride', '-Rp25.000', 'Travel'),
      TransactionModel('Hotel Booking', '-Rp750.000', 'Travel'),
      TransactionModel('Coffee Shop', '-Rp35.000', 'Food'),
      TransactionModel('Lunch at Warung', '-Rp45.000', 'Food'),
      TransactionModel('Concert Ticket', '-Rp120.000', 'Event'),
      TransactionModel('Cinema XXI', '-Rp60.000', 'Movies'),
      TransactionModel('Online Shopping', '-Rp300.000', 'Shop'),
      TransactionModel('Monthly Savings', '-Rp500.000', 'Savings'),
      TransactionModel('Salary', '+Rp5.000.000', 'Income'),
      TransactionModel('Freelance Project', '+Rp1.500.000', 'Income'),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), 
      appBar: AppBar(
        title: const Text('Finance Mate'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1565C0), 
        foregroundColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.lightBlueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Cards',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D47A1),
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  AtmCard(
                    bankName: 'Blue Bank',
                    cardNumber: '**** 2345',
                    balance: 'Rp12.500.000',
                    color1: Color(0xFF1976D2),
                    color2: Color(0xFF64B5F6),
                  ),
                  AtmCard(
                    bankName: 'Ocean Finance',
                    cardNumber: '**** 8765',
                    balance: 'Rp5.350.000',
                    color1: Color(0xFF1565C0),
                    color2: Color(0xFF90CAF9),
                  ),
                  AtmCard(
                    bankName: 'SkyPay',
                    cardNumber: '**** 4352',
                    balance: 'Rp10.500.000',
                    color1: Color(0xFF0D47A1),
                    color2: Color(0xFF64B5F6),
                  ),
                  AtmCard(
                    bankName: 'Aqua Bank',
                    cardNumber: '**** 8934',
                    balance: 'Rp7.500.000',
                    color1: Color(0xFF1E88E5),
                    color2: Color(0xFF90CAF9),
                  ),
                ],
              ).animate().fadeIn(duration: 800.ms).slideX(begin: 0.2),
            ),

            const SizedBox(height: 28),

            const Text(
              'Menu',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D47A1),
              ),
            ),
            const SizedBox(height: 12),

            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                GridMenuItem(icon: Icons.health_and_safety, label: 'Health'),
                GridMenuItem(icon: Icons.travel_explore, label: 'Travel'),
                GridMenuItem(icon: Icons.fastfood, label: 'Food'),
                GridMenuItem(icon: Icons.event, label: 'Event'),
                GridMenuItem(icon: Icons.savings, label: 'Savings'),
                GridMenuItem(icon: Icons.shopping_cart, label: 'Shop'),
                GridMenuItem(icon: Icons.movie, label: 'Movies'),
                GridMenuItem(icon: Icons.account_balance_wallet, label: 'Income'),
              ],
            ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.9, 0.9)),

            const SizedBox(height: 28),

            const Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D47A1),
              ),
            ),
            const SizedBox(height: 8),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return TransactionItem(transaction: transactions[index])
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.2);
              },
            ),
          ],
        ),
      ),
    );
  }
}
