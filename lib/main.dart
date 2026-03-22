import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_watchlist/core/theme/app_theme.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_event.dart';
import 'package:stock_watchlist/features/watchlist/presentation/screens/watchlist_screen.dart';

void main() {
  runApp(const StockWatchlistApp());
}

class StockWatchlistApp extends StatelessWidget {
  const StockWatchlistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WatchlistBloc()..add(const LoadStocks()),
      child: MaterialApp(
        title: 'My Watchlist',
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: ThemeMode.system,
        home: const WatchlistScreen(),
      ),
    );
  }
}
