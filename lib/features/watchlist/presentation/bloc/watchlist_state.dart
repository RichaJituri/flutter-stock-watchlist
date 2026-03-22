import 'package:equatable/equatable.dart';
import 'package:stock_watchlist/features/watchlist/data/models/stock.dart';

class WatchlistState extends Equatable {
  const WatchlistState({required this.stocks, this.loaded = false});

  final List<Stock> stocks;

  /// After the first load finishes — even if the list is empty.
  final bool loaded;

  @override
  List<Object?> get props => [stocks, loaded];
}
