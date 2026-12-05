import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/expense.dart';
import 'repository_provider.dart';

/// AsyncNotifier: holds state that is loaded asynchronously (from disk)
/// and exposes methods (add, remove) that change that state.
/// The UI sees the state as AsyncValue: loading / data / error.
class ExpenseListNotifier extends AsyncNotifier<List<Expense>> {
  /// build() runs the first time the provider is used.
  /// Its return value becomes the initial state.
  @override
  Future<List<Expense>> build() {
    // ref.watch: get a value AND rebuild when it changes (use in build).
    // ref.read: get a value once, without listening (use in methods/callbacks).
    return ref.watch(expenseRepositoryProvider).loadExpenses();
  }

  Future<void> addExpense({
    required String title,
    required double amount,
    required ExpenseCategory category,
  }) async {
    final expense = Expense(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      amount: amount,
      category: category,
      date: DateTime.now(),
    );
    final current = await future; // wait until the initial load is done
    final updated = [expense, ...current]; // new list = immutable update
    state = AsyncData(updated); // assigning state notifies all listeners
    await ref.read(expenseRepositoryProvider).saveExpenses(updated);
  }

  Future<void> removeExpense(String id) async {
    final current = await future;
    final updated = current.where((e) => e.id != id).toList();
    state = AsyncData(updated);
    await ref.read(expenseRepositoryProvider).saveExpenses(updated);
  }
}

final expenseListProvider =
    AsyncNotifierProvider<ExpenseListNotifier, List<Expense>>(
  ExpenseListNotifier.new,
);

/// StateProvider: a simple value that the UI can change directly.
/// null means "All categories".
final selectedCategoryProvider = StateProvider<ExpenseCategory?>((ref) => null);

/// Derived Provider: computes a value from other providers.
/// Because it uses ref.watch, it recalculates automatically
/// whenever the expense list or the selected filter changes.
final filteredExpensesProvider = Provider<List<Expense>>((ref) {
  final expenses = ref.watch(expenseListProvider).valueOrNull ?? [];
  final category = ref.watch(selectedCategoryProvider);
  if (category == null) return expenses;
  return expenses.where((e) => e.category == category).toList();
});

/// Total of the currently visible (filtered) expenses.
final totalProvider = Provider<double>((ref) {
  final expenses = ref.watch(filteredExpensesProvider);
  return expenses.fold(0.0, (sum, e) => sum + e.amount);
});
