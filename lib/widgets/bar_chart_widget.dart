import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class CategoryBarChartWidget extends StatelessWidget {
  final Map<String, double> categoryTotals;
  final double maxAmount;

  const CategoryBarChartWidget({
    super.key,
    required this.categoryTotals,
    required this.maxAmount,
  });

  @override
  Widget build(BuildContext context) {
    if (categoryTotals.isEmpty || maxAmount == 0) {
      return Container(
        height: 150,
        alignment: Alignment.center,
        child: const Text(
          'No expense data to display.',
          style: TextStyle(color: Color(0xFF94A3B8)),
        ),
      );
    }

    final sortedEntries = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Column(
      children: sortedEntries.map((entry) {
        final catData = TransactionModel.getCategoryData(entry.key);
        final ratio = (entry.value / maxAmount).clamp(0.0, 1.0);

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(catData.icon, size: 18, color: catData.color),
                      const SizedBox(width: 8),
                      Text(
                        entry.key,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '\$${entry.value.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: catData.color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              // Bar Progress Track
              Stack(
                children: [
                  Container(
                    height: 10,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: ratio,
                    child: Container(
                      height: 10,
                      decoration: BoxDecoration(
                        color: catData.color,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
