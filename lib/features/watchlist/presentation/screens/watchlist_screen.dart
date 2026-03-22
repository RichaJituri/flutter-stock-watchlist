import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_event.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_state.dart';
import 'package:stock_watchlist/features/watchlist/presentation/widgets/stock_list_item.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Watchlist')),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          if (!state.loaded && state.stocks.isEmpty) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }

          if (state.loaded && state.stocks.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  'No stocks yet, add some to track 📉',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            );
          }

          return ReorderableListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            physics: const BouncingScrollPhysics(),
            buildDefaultDragHandles: false,
            proxyDecorator: _dragShadow,
            itemCount: state.stocks.length,
            onReorder: (oldIndex, newIndex) {
              context.read<WatchlistBloc>().add(
                ReorderStocks(oldIndex: oldIndex, newIndex: newIndex),
              );
            },
            itemBuilder: (context, index) {
              final stock = state.stocks[index];
              return Padding(
                key: ValueKey(stock.symbol),
                padding: EdgeInsets.only(
                  bottom: index < state.stocks.length - 1 ? 12 : 0,
                ),
                child: StockListItem(index: index, stock: stock),
              );
            },
          );
        },
      ),
    );
  }

  static Widget _dragShadow(
    Widget child,
    int index,
    Animation<double> animation,
  ) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(animation.value);
        return Material(
          elevation: lerpDouble(0, 10, t)!,
          borderRadius: BorderRadius.circular(12),
          shadowColor: Colors.black.withValues(alpha: 0.35),
          color: Colors.transparent,
          child: child,
        );
      },
      child: child,
    );
  }
}
