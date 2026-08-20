import 'package:flutter_test/flutter_test.dart';
import 'package:auction_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CrickHuntApp());
    expect(find.text('CRICK HUNT'), findsWidgets);
  });
}
