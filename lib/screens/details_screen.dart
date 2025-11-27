import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () {},
        ),
        title: const Text(
          'Details',
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Balance
            const Text(
              'Total Balance',
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text(
                  '\$500,500.00',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.incomeGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '12.0% from last month',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.incomeGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Send Money Section
            const Text(
              'Send Money',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _ContactCircle(name: 'Niles'),
                const SizedBox(width: 12),
                _ContactCircle(),
                const SizedBox(width: 12),
                _ContactCircle(),
                const SizedBox(width: 12),
                _ContactCircle(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactCircle extends StatelessWidget {
  final String? name;

  const _ContactCircle({this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: AppColors.primaryBlue,
          child: const Icon(Icons.person, color: Colors.white, size: 28),
        ),
        if (name != null) ...[
          const SizedBox(height: 8),
          Text(
            name!,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ],
    );
  }
}
