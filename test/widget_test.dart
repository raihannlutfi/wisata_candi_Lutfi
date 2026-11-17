// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wisata_candi/screens/home_screen.dart';

void main() {
  Future<void> pumpHomeScreen(WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );
  }

  testWidgets('tap updates the action label', (WidgetTester tester) async {
    await pumpHomeScreen(tester);

    await tester.tap(find.text('Aksi'));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Pengguna Melakukan Tap'), findsOneWidget);
  });

  testWidgets('double tap updates the action label', (WidgetTester tester) async {
    await pumpHomeScreen(tester);

    final position = tester.getCenter(find.text('Aksi'));
    final firstTap = await tester.startGesture(position);
    await firstTap.up();
    await tester.pump(const Duration(milliseconds: 50));
    final secondTap = await tester.startGesture(position);
    await secondTap.up();
    await tester.pump();

    expect(find.text('Pengguna melakukan Double tap'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
  });

  testWidgets('long press updates the action label', (WidgetTester tester) async {
    await pumpHomeScreen(tester);

    await tester.longPress(find.text('Aksi'));
    await tester.pump();

    expect(find.text('Pengguna melakukan Long press tap'), findsOneWidget);
  });
}
