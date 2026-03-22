import 'package:stock_watchlist/features/watchlist/data/models/stock.dart';

/// Static stock data.
class WatchlistMockData {
  WatchlistMockData._();

  static const List<Stock> _all = [
    Stock(symbol: 'AAPL', name: 'Apple Inc.', price: 178.42, change: 2.15),
    Stock(
      symbol: 'MSFT',
      name: 'Microsoft Corp.',
      price: 415.06,
      change: -1.82,
    ),
    Stock(symbol: 'GOOGL', name: 'Alphabet Inc.', price: 141.18, change: 0.64),
    Stock(
      symbol: 'AMZN',
      name: 'Amazon.com Inc.',
      price: 178.25,
      change: -2.40,
    ),
    Stock(symbol: 'NVDA', name: 'NVIDIA Corp.', price: 875.30, change: 18.90),
    Stock(
      symbol: 'META',
      name: 'Meta Platforms Inc.',
      price: 484.12,
      change: 3.05,
    ),
    Stock(symbol: 'TSLA', name: 'Tesla Inc.', price: 172.63, change: -4.12),
  ];

  static List<Stock> stocks() => List<Stock>.from(_all);
}
