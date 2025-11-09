import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SimplePieChart extends StatelessWidget {
  final double income;
  final double expense;
  const SimplePieChart({
    super.key,
    required this.income,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    double total = income + expense;

    if (total == 0) {
      return PieChart(
        PieChartData(
          centerSpaceRadius: 50,
          sectionsSpace: 2,
          sections: [
            PieChartSectionData(
              color: Color(0xFFB0C4DE),
              value: 50,
              radius: 40,
            ),
            PieChartSectionData(
              color: Color(0xFF87CEEB),
              value: 50,
              radius: 40,
            ),
          ],
        ),
      );
    }

    double incomePercent = (income / total) * 100;
    double expensePercent = (expense / total) * 100;

    return PieChart(
      PieChartData(
        centerSpaceRadius: 50,
        sectionsSpace: 2,
        sections: [
          PieChartSectionData(
            color: const Color(0xFF6DD5ED),
            value: incomePercent,
            title: 'Income\n${incomePercent.toInt()}%',
            titleStyle: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
            radius: 45,
          ),
          PieChartSectionData(
            color: const Color(0xFF2193B0),
            value: expensePercent,
            title: 'Expense\n${expensePercent.toInt()}%',
            titleStyle: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
            radius: 45,
          ),
        ],
      ),
    );
  }
}
