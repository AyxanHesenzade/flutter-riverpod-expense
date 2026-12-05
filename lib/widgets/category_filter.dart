import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/expense.dart';
import '../providers/expense_providers.dart';

class CategoryFilter extends ConsumerWidget {
  const CategoryFilter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedCategoryProvider);

    // Inside callbacks use ref.read, not ref.watch:
    // we only want to change the value, not listen to it.
    void select(ExpenseCategory? c) =>
        ref.read(selectedCategoryProvider.notifier).state = c;

    Widget chip(String label, ExpenseCategory? value) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: FilterChip(
            label: Text(label),
            selected: selected == value,
            onSelected: (_) => select(value),
          ),
        );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          chip('All', null),
          for (final c in ExpenseCategory.values) chip(c.label, c),
        ],
      ),
    );
  }
}
