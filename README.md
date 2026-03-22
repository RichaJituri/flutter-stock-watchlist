# My stock watchlist (Flutter)

Small Flutter app: a list of stocks you can **reorder** (long-press the handle and drag) and **remove** (trash icon → confirm). Everything is **fake local data**—no API, no keys.

## What’s in here

- **`WatchlistBloc`** holds the current `List<Stock>` plus a `loaded` flag so we don’t show a spinner forever after you delete the last row.
- **`LoadStocks`** fills the list from `WatchlistMockData`.
- **`ReorderStocks`** / **`RemoveStock`** update that list and emit a new state. The bloc always works on a **copy** of the list (`List.of` / `List.from`) so we’re not mutating the previous state in place.

## Reordering (the annoying index bit)

`ReorderableListView` gives you `oldIndex` and `newIndex`, but `newIndex` is based on the list **after** the item is lifted out. If you’re moving **down** the list, you usually need to subtract 1 from `newIndex` so `insert` lands in the right place. That’s the `if (oldIndex < newIndex) newIndex--` you’ll see in the bloc.

## Run it

```bash
flutter pub get
flutter run
```

Tests: `flutter test` · Analyzer: `flutter analyze`

## Stack

`flutter_bloc` + `equatable`. Theme is Material 3 with a teal seed color so it’s not the stock blue template vibe.
