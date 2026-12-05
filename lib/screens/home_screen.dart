import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/expense_providers.dart';
import '../widgets/category_filter.dart';
import '../widgets/expense_tile.dart';
import '../widgets/total_card.dart';
import 'add_expense_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the async list to know loading / error status,
    // and the derived provider for what to show.
    final asyncExpenses = ref.watch(expenseListProvider);
    final expenses = ref.watch(filteredExpensesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: Column(
        children: [
          const TotalCard(),
          const CategoryFilter(),
          const SizedBox(height: 8),
          Expanded(
            // AsyncValue.when handles the three async states.
            child: asyncExpenses.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (_) => expenses.isEmpty
                  ? const Center(child: Text('No expenses yet'))
                  : ListView.builder(
                      itemCount: expenses.length,
                      itemBuilder: (context, i) {
                        final expense = expenses[i];
                        return Dismissible(
                          key: ValueKey(expense.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            color: Theme.of(context).colorScheme.errorContainer,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(Icons.delete),
                          ),
                          // ref.read in a callback: call a method once.
                          onDismissed: (_) => ref
                              .read(expenseListProvider.notifier)
                              .removeExpense(expense.id),
                          child: ExpenseTile(expense: expense),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
