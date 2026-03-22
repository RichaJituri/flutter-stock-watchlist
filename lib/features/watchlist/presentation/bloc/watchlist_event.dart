import 'package:equatable/equatable.dart';

sealed class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

final class LoadStocks extends WatchlistEvent {
  const LoadStocks();
}

final class ReorderStocks extends WatchlistEvent {
  const ReorderStocks({required this.oldIndex, required this.newIndex});

  final int oldIndex;
  final int newIndex;

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

final class RemoveStock extends WatchlistEvent {
  const RemoveStock(this.index);

  final int index;

  @override
  List<Object?> get props => [index];
}
