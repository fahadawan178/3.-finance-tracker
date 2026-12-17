import 'package:flutter/material.dart';

enum TransactionType { income, expense }

class CategoryData {
  final String name;
  final IconData icon;
  final Color color;

  const CategoryData({
    required this.name,
    required this.icon,
    required this.color,
  });
}

class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final String category;
  final DateTime date;
  final TransactionType type;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.type,
  });

  TransactionModel copyWith({
    String? id,
    String? title,
    double? amount,
    String? category,
    DateTime? date,
    TransactionType? type,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      type: type ?? this.type,
    );
  }

  // Categories helper
  static const List<CategoryData> expenseCategories = [
    CategoryData(name: 'Food & Dining', icon: Icons.restaurant, color: Color(0xFFEF4444)),
    CategoryData(name: 'Transport', icon: Icons.directions_bus, color: Color(0xFFF59E0B)),
    CategoryData(name: 'Shopping', icon: Icons.shopping_bag, color: Color(0xFFEC4899)),
    CategoryData(name: 'Bills & Utilities', icon: Icons.receipt_long, color: Color(0xFF8B5CF6)),
    CategoryData(name: 'Entertainment', icon: Icons.movie, color: Color(0xFF3B82F6)),
    CategoryData(name: 'Health', icon: Icons.medical_services, color: Color(0xFF10B981)),
    CategoryData(name: 'Education', icon: Icons.school, color: Color(0xFF6366F1)),
    CategoryData(name: 'Other Expense', icon: Icons.more_horiz, color: Color(0xFF64748B)),
  ];

  static const List<CategoryData> incomeCategories = [
    CategoryData(name: 'Salary', icon: Icons.payments, color: Color(0xFF10B981)),
    CategoryData(name: 'Freelance', icon: Icons.work, color: Color(0xFF3B82F6)),
    CategoryData(name: 'Investments', icon: Icons.trending_up, color: Color(0xFF8B5CF6)),
    CategoryData(name: 'Gift', icon: Icons.card_giftcard, color: Color(0xFFEC4899)),
    CategoryData(name: 'Other Income', icon: Icons.attach_money, color: Color(0xFFF59E0B)),
  ];

  static CategoryData getCategoryData(String categoryName) {
    for (var cat in [...expenseCategories, ...incomeCategories]) {
      if (cat.name == categoryName) return cat;
    }
    return const CategoryData(
      name: 'Other',
      icon: Icons.category,
      color: Color(0xFF64748B),
    );
  }
}
