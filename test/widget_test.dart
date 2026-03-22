import 'package:flutter_test/flutter_test.dart';
import 'package:stock_watchlist/main.dart';

void main() {
  testWidgets('loads mock tickers', (WidgetTester tester) async {
    await tester.pumpWidget(const StockWatchlistApp());
    await tester.pumpAndSettle();

    expect(find.text('My Watchlist'), findsOneWidget);
    expect(find.text('AAPL'), findsOneWidget);
    expect(find.text('MSFT'), findsOneWidget);
  });
}
