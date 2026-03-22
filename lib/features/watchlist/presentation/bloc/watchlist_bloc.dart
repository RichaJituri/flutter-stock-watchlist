import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_watchlist/features/watchlist/data/models/stock.dart';
import 'package:stock_watchlist/features/watchlist/data/watchlist_mock_data.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_event.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(const WatchlistState(stocks: [])) {
    on<LoadStocks>(_onLoad);
    on<ReorderStocks>(_onReorder);
    on<RemoveStock>(_onRemove);
  }

  void _onLoad(LoadStocks event, Emitter<WatchlistState> emit) {
    emit(WatchlistState(stocks: WatchlistMockData.stocks(), loaded: true));
  }

  void _onReorder(ReorderStocks event, Emitter<WatchlistState> emit) {
    final items = List<Stock>.of(state.stocks);
    if (event.oldIndex < 0 ||
        event.oldIndex >= items.length ||
        event.newIndex < 0 ||
        event.newIndex > items.length) {
      return;
    }

    // Flutter's callback uses an index that assumes the row is already gone
    // nudge down by one when dragging toward the bottom.
    var newIndex = event.newIndex;
    if (event.oldIndex < newIndex) {
      newIndex -= 1;
    }

    final moved = items.removeAt(event.oldIndex);
    items.insert(newIndex, moved);
    emit(WatchlistState(stocks: items, loaded: state.loaded));
  }

  void _onRemove(RemoveStock event, Emitter<WatchlistState> emit) {
    final items = List<Stock>.from(state.stocks);
    if (event.index < 0 || event.index >= items.length) return;

    items.removeAt(event.index);
    emit(WatchlistState(stocks: items, loaded: state.loaded));
  }
}
