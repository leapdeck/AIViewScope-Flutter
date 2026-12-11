import 'package:flutter_test/flutter_test.dart';

import 'package:aiviewscope/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AiViewScopeApp());
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Model Viewscope'), findsOneWidget);
  });
}
