import 'package:flutter_test/flutter_test.dart';

import 'package:polimarket_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PoliMarketApp());

    // Verify that the app builds without errors
    expect(find.text('Productos'), findsOneWidget);
    expect(find.text('Personas'), findsOneWidget);
  });
}
