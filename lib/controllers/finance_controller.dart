import 'package:get/get.dart';
import '../models/transaction_model.dart';

class FinanceController extends GetxController {
  // Reactive list of transactions
  final RxList<TransactionModel> transactions = <TransactionModel>[
    TransactionModel(
      id: '1',
      title: 'Monthly Salary',
      amount: 3500.00,
      category: 'Salary',
      date: DateTime.now().subtract(const Duration(days: 2)),
      type: TransactionType.income,
    ),
    TransactionModel(
      id: '2',
      title: 'Supermarket Grocery',
      amount: 145.80,
      category: 'Food & Dining',
      date: DateTime.now().subtract(const Duration(days: 1)),
      type: TransactionType.expense,
    ),
    TransactionModel(
      id: '3',
      title: 'Electricity & Water Bill',
      amount: 92.50,
      category: 'Bills & Utilities',
      date: DateTime.now().subtract(const Duration(days: 3)),
      type: TransactionType.expense,
    ),
    TransactionModel(
      id: '4',
      title: 'UI Design Freelance',
      amount: 650.00,
      category: 'Freelance',
      date: DateTime.now().subtract(const Duration(days: 4)),
      type: TransactionType.income,
    ),
    TransactionModel(
      id: '5',
      title: 'New Headphones',
      amount: 129.99,
      category: 'Shopping',
      date: DateTime.now().subtract(const Duration(days: 5)),
      type: TransactionType.expense,
    ),
    TransactionModel(
      id: '6',
      title: 'Fuel / Gas Station',
      amount: 45.00,
      category: 'Transport',
      date: DateTime.now().subtract(const Duration(days: 6)),
      type: TransactionType.expense,
    ),
  ].obs;

  // Filter state
  final RxString selectedTypeFilter = 'All'.obs; // 'All', 'Income', 'Expense'
  final RxString searchQuery = ''.obs;

  // Total Income
  double get totalIncome {
    return transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  // Total Expenses
  double get totalExpenses {
    return transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  // Available Balance
  double get totalBalance => totalIncome - totalExpenses;

  // Category-wise Expense Totals
  Map<String, double> get categoryExpenseTotals {
    final Map<String, double> totals = {};
    for (var t in transactions.where((e) => e.type == TransactionType.expense)) {
      totals[t.category] = (totals[t.category] ?? 0.0) + t.amount;
    }
    return totals;
  }

  // Category-wise Income Totals
  Map<String, double> get categoryIncomeTotals {
    final Map<String, double> totals = {};
    for (var t in transactions.where((e) => e.type == TransactionType.income)) {
      totals[t.category] = (totals[t.category] ?? 0.0) + t.amount;
    }
    return totals;
  }

  // Filtered Transactions
  List<TransactionModel> get filteredTransactions {
    return transactions.where((t) {
      final matchesSearch =
          t.title.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
              t.category.toLowerCase().contains(searchQuery.value.toLowerCase());

      if (selectedTypeFilter.value == 'Income') {
        return matchesSearch && t.type == TransactionType.income;
      } else if (selectedTypeFilter.value == 'Expense') {
        return matchesSearch && t.type == TransactionType.expense;
      }
      return matchesSearch;
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  // Actions
  void addTransaction(TransactionModel transaction) {
    transactions.add(transaction);
  }

  void updateTransaction(TransactionModel updatedTransaction) {
    final index = transactions.indexWhere((t) => t.id == updatedTransaction.id);
    if (index != -1) {
      transactions[index] = updatedTransaction;
    }
  }

  void deleteTransaction(String id) {
    transactions.removeWhere((t) => t.id == id);
  }

  void setTypeFilter(String filter) {
    selectedTypeFilter.value = filter;
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }
}
