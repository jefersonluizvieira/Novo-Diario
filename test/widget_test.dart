import 'package:flutter_test/flutter_test.dart';
import 'package:novo_diario/main.dart';

void main() {
  testWidgets('App builds and shows login', (WidgetTester tester) async {
    await tester.pumpWidget(NovoDiarioApp());
    expect(find.text('Login'), findsOneWidget);
  });
}
