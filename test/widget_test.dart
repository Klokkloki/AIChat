import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pulsar_messenger/main.dart'; // Исправлен импорт

void main() {
  testWidgets('Welcome screen displays logo, title, and button', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PulsarMessenger()); // Исправлено на PulsarMessenger
    await tester.pump(const Duration(seconds: 3)); // Ждем завершения анимаций (3 сек)

    // Verify that the logo is displayed
    expect(find.byType(Image), findsOneWidget);

    // Verify that the title "Pulsar Messenger" is displayed
    expect(find.text('Pulsar Messenger'), findsOneWidget);

    // Verify that the "Начать" button is displayed
    expect(find.text('Начать'), findsOneWidget);
  });
}