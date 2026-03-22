import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_watchlist/features/watchlist/data/models/stock.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'package:stock_watchlist/features/watchlist/presentation/bloc/watchlist_event.dart';

class StockListItem extends StatelessWidget {
  const StockListItem({super.key, required this.index, required this.stock});

  final int index;
  final Stock stock;

  static double _percentChange(Stock s) {
    final prev = s.price - s.change;
    if (prev == 0) return 0;
    return 100 * s.change / prev;
  }

  static Color _trendColor(BuildContext context, double change) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    if (change >= 0) {
      return dark ? const Color(0xFF81C784) : const Color(0xFF2E7D32);
    }
    return dark ? const Color(0xFFE57373) : const Color(0xFFC62828);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pct = _percentChange(stock);
    final trend = _trendColor(context, stock.change);
    final muted = theme.colorScheme.onSurfaceVariant;

    return _stockCard(context, trend, muted, pct, theme);
  }

  Widget _stockCard(
    BuildContext context,
    Color trend,
    Color muted,
    double pct,
    ThemeData theme,
  ) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.none,
      child: Padding(
        padding: const EdgeInsets.only(left: 8, right: 4, top: 12, bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Icon(Icons.drag_handle_rounded, color: muted, size: 22),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    stock.symbol,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    stock.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(color: muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            SizedBox(
              width: 122,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 70,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: Text(
                            _formatPrice(stock.price),
                            maxLines: 1,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: Text(
                            _formatPercent(pct),
                            maxLines: 1,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: trend,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Tooltip(
                    message: 'Remove from watchlist',
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        onTap: () => _confirmDelete(context),
                        customBorder: const CircleBorder(),
                        child: SizedBox(
                          width: 48,
                          height: 48,
                          child: Center(
                            child: Icon(
                              Icons.delete_outline_rounded,
                              size: 26,
                              color: theme.colorScheme.error,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('Remove stock'),
            content: const Text('Remove this stock from watchlist?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(ctx).colorScheme.error,
                ),
                child: const Text('Remove'),
              ),
            ],
          ),
    );

    if (ok == true && context.mounted) {
      context.read<WatchlistBloc>().add(RemoveStock(index));
    }
  }

  static String _formatPrice(double value) => '\$${value.toStringAsFixed(2)}';

  static String _formatPercent(double pct) {
    final sign = pct > 0 ? '+' : '';
    return '$sign${pct.toStringAsFixed(2)}%';
  }
}
