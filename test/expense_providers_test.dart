import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_expense_app/models/expense.dart';
import 'package:riverpod_expense_app/providers/expense_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    // Fake, in-memory SharedPreferences for tests.
    SharedPreferences.setMockInitialValues({});
    // ProviderContainer = ProviderScope without widgets.
    container = ProviderContainer();
  });

  tearDown(() => container.dispose());

  test('starts empty', () async {
    expect(await container.read(expenseListProvider.future), isEmpty);
    expect(container.read(totalProvider), 0);
  });

  test('add, filter, total and remove', () async {
    final notifier = container.read(expenseListProvider.notifier);
    await notifier.addExpense(
        title: 'Lunch', amount: 10, category: ExpenseCategory.food);
    await notifier.addExpense(
        title: 'Bus', amount: 2.5, category: ExpenseCategory.transport);

    expect(container.read(filteredExpensesProvider).length, 2);
    expect(container.read(totalProvider), 12.5);

    container.read(selectedCategoryProvider.notifier).state =
        ExpenseCategory.food;
    expect(container.read(filteredExpensesProvider).single.title, 'Lunch');
    expect(container.read(totalProvider), 10);

    final id = container.read(filteredExpensesProvider).single.id;
    await notifier.removeExpense(id);
    expect(container.read(filteredExpensesProvider), isEmpty);
    expect(container.read(totalProvider), 0);
  });

  test('persists to SharedPreferences', () async {
    await container.read(expenseListProvider.notifier).addExpense(
        title: 'Rent', amount: 300, category: ExpenseCategory.bills);

    // A brand-new container loads from the (mock) storage.
    final fresh = ProviderContainer();
    addTearDown(fresh.dispose);
    final loaded = await fresh.read(expenseListProvider.future);
    expect(loaded.single.title, 'Rent');
    expect(loaded.single.category, ExpenseCategory.bills);
  });
}
