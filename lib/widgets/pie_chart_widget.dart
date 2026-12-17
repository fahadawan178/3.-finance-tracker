import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class PieChartWidget extends StatelessWidget {
  final Map<String, double> categoryTotals;
  final double totalAmount;

  const PieChartWidget({
    super.key,
    required this.categoryTotals,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    if (categoryTotals.isEmpty || totalAmount == 0) {
      return Container(
        height: 200,
        alignment: Alignment.center,
        child: const Text(
          'No transaction data for chart visualization.',
          style: TextStyle(color: Color(0xFF94A3B8)),
        ),
      );
    }

    final entries = categoryTotals.entries.toList();

    return Column(
      children: [
        SizedBox(
          height: 180,
          width: 180,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(180, 180),
                painter: _DonutChartPainter(categoryTotals: categoryTotals, total: totalAmount),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                  Text(
                    '\$${totalAmount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Chart Legend Grid
        Wrap(
          spacing: 16,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: entries.map((entry) {
            final catData = TransactionModel.getCategoryData(entry.key);
            final percentage = ((entry.value / totalAmount) * 100).toStringAsFixed(1);

            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: catData.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${entry.key} ($percentage%)',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  final Map<String, double> categoryTotals;
  final double total;

  _DonutChartPainter({required this.categoryTotals, required this.total});

  @override
  void paint(Canvas canvas, Size size) {
    if (total == 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 26.0;

    final rect = Rect.fromCircle(center: center, radius: radius - strokeWidth / 2);

    double startAngle = -math.pi / 2; // Start from top

    for (var entry in categoryTotals.entries) {
      final catData = TransactionModel.getCategoryData(entry.key);
      final sweepAngle = (entry.value / total) * 2 * math.pi;

      final paint = Paint()
        ..color = catData.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) {
    return oldDelegate.total != total || oldDelegate.categoryTotals != categoryTotals;
  }
}
