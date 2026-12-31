import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:text_utility_toolkit/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('first launch onboarding leads to toolkit home', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ToolkitApp());
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Text Utility Toolkit'), findsOneWidget);
    await tester.ensureVisible(find.text('Get started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.text('Your text toolbox'), findsOneWidget);
  });
}
