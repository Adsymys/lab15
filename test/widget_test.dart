import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_function_app/main.dart';

void main() {
  testWidgets('Check title text widget', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text("AV-31: Lev's last Flutter App"), findsOneWidget);
  });

  testWidgets('Check FloatingActionButton with electric_car icon', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);

    final icon = tester.widget<FloatingActionButton>(fab).child as Icon;
    expect(icon.icon, Icons.electric_car);
  });

  testWidgets('Check counter increment step', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    final fab = find.byType(FloatingActionButton);
    expect(fab, findsOneWidget);

    await tester.tap(fab);
    await tester.pump();

    expect(find.text('Current x: 1'), findsOneWidget);
  });
}
