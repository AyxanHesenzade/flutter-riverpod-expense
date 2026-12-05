import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/expense_providers.dart';

/// ConsumerWidget: like StatelessWidget, but build() also gets a `ref`
/// so the widget can watch providers and rebuild when they change.
class TotalCard extends ConsumerWidget {
  const TotalCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(totalProvider);
    final textTheme = Theme.of(context).textTheme;
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total', style: textTheme.titleLarge),
            Text('\$${total.toStringAsFixed(2)}',
                style: textTheme.headlineSmall),
          ],
        ),
      ),
    );
  }
}
