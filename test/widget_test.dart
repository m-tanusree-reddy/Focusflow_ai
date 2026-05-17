import 'package:flutter_test/flutter_test.dart';
import 'package:focusflow_app/main.dart';

void main() {
  testWidgets('FocusFlow onboarding smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FocusFlowApp());

    // Verify that our onboarding greeting renders.
    expect(find.text("Let's make today easier 💙"), findsOneWidget);
  });
}
