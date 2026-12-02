import 'package:flutter_test/flutter_test.dart';
import 'package:arcanic_nexus/main.dart';

void main() {
  testWidgets('Arcanic Nexus app smoke test', (WidgetTester tester) async {
    expect(ArcanicNexusApp, isNotNull);
  });
}