# Riverpod Expense Tracker

A small Flutter learning app: add expenses (title, amount, category), list them,
swipe to delete, filter by category, and see the total at the top.
Data is saved locally as JSON with `shared_preferences`.

## Structure
- `lib/models/` - `Expense` data class (toJson/fromJson)
- `lib/data/` - `ExpenseRepository` (shared_preferences)
- `lib/providers/` - all Riverpod providers
- `lib/screens/`, `lib/widgets/` - UI (Material 3)

## Riverpod concepts used
- **ProviderScope** - wraps the app and stores provider state.
- **Provider** - shares a value (the repository) and derived values (filtered list, total).
- **AsyncNotifier / AsyncNotifierProvider** - async-loaded expense list with `addExpense` / `removeExpense`.
- **StateProvider** - the selected category filter.
- **ref.watch vs ref.read** - `watch` listens and rebuilds; `read` gets a value once (use in callbacks).
- **ConsumerWidget / ConsumerStatefulWidget** - widgets that get a `ref`.
- **ProviderContainer** - used in unit tests without any widgets.

## Run
```
flutter pub get
flutter run
flutter test
```
