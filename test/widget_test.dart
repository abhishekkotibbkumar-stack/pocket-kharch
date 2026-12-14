import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_kharch/main.dart';

void main() {
  testWidgets('PocketKharchApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PocketKharchApp());

    // Verify that Pocket Kharch app loads.
    expect(find.byType(PocketKharchApp), findsOneWidget);
  });
}
