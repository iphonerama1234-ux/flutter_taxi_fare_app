import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_taxi_fare_app/main.dart';

void main() {
  testWidgets('TaxiFareApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TaxiFareApp());
    expect(find.text('Taxi Fare Calculator'), findsOneWidget);
  });
}