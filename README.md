# Flutter Watchlist App (BLoC)

## Overview

I built this as a small Flutter app that behaves like the watchlist you’d see in a trading app: a list of tickers you can **reorder** and **strip out** when you don’t care about them anymore. There’s no backend—just mock data so the UI and state flow stay easy to follow.

The idea was to get that “long-press, drag, drop” feel without bolting on a bunch of extra layers I’d never touch again.

## Features

- **Drag-and-drop reordering** — grab the handle, move the row; the list order updates in state.
- **Delete a stock** — trash icon, quick confirm dialog, then it’s gone from the list.
- **Smooth enough UX** — bouncing scroll, a bit of elevation while you drag, spacing that doesn’t feel cramped.
- **BLoC for state** — events in, new state out; the screen just rebuilds off that.

## Approach

I went with **BLoC** because this app is basically “here’s a list, sometimes change its order, sometimes remove a row.” That maps cleanly to **events** (`LoadStocks`, `ReorderStocks`, `RemoveStock`) and a single piece of state (`WatchlistState` with the current list plus a `loaded` flag so an empty list doesn’t look like an endless spinner).

Flow in practice: the UI fires an event → the bloc updates a **new** list → `BlocBuilder` rebuilds. I’m not sprinkling `setState` around the tree or passing callbacks through five widgets.

## Reorder logic

`ReorderableListView` is handy but the indices it gives you are a little unintuitive: `newIndex` assumes the item you’re dragging has **already been removed** from the list. So if you’re dragging **down** (`oldIndex < newIndex`), the slot you want is actually **one lower** than `newIndex` says. I do the usual fix: subtract 1 from `newIndex` in that case, then `removeAt(oldIndex)` and `insert` at the adjusted index. Sounds fiddly, but it’s the standard Flutter gotcha once you’ve hit it once.

## Delete functionality

Delete is just another event: **`RemoveStock(index)`**. The bloc copies the current list with `List.from` (or `List.of` for reorder), removes that index, and emits a fresh `WatchlistState`. I don’t mutate the old list in place—keeps things predictable and matches how I think about BLoC state.

## Project Structure

```
lib/
├── core/
│   └── theme/          # light/dark Material 3 theme
├── features/watchlist/
│   ├── data/
│   │   ├── models/     # Stock model
│   │   └── watchlist_mock_data.dart
│   └── presentation/
│       ├── bloc/       # events, state, WatchlistBloc
│       ├── screens/    # WatchlistScreen
│       └── widgets/    # StockListItem (row UI)
└── main.dart
```

Nothing fancy—`core` for shared theme, `features/watchlist` for everything watchlist-related.

## Code quality & decisions

- I cared more about **readability** than patterns for their own sake.
- **`StockListItem`** is one widget for the row so the screen doesn’t turn into a 200-line `build`.
- I **didn’t** split into extra layers (no separate repository interface for mock data, etc.)—that would’ve been noise here.
- UI stays dumb: it dispatches events and renders state; the bloc owns the list rules.

## How to run

```bash
flutter pub get
flutter run
```

Optional:

```bash
flutter test
flutter analyze
```

## Screenshots

Add screenshots here (e.g. list view, drag in progress, empty state, delete dialog).
