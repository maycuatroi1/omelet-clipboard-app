import 'package:flutter_test/flutter_test.dart';
import 'package:omelet_clipboard_app/main.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const OmeletClipboardApp());
    expect(find.text('Omelet Clipboard'), findsOneWidget);
  });
}
