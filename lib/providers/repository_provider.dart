import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/expense_repository.dart';

/// Provider: the simplest provider. It creates a value once and shares it.
/// Here it gives the whole app one ExpenseRepository instance.
/// In tests you could replace it with `overrideWithValue(...)`.
final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepository();
});
