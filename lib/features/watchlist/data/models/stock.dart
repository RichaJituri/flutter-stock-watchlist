import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  const Stock({
    required this.symbol,
    required this.name,
    required this.price,
    required this.change,
  });

  final String symbol;
  final String name;
  final double price;
  final double change;

  @override
  List<Object?> get props => [symbol, name, price, change];
}
