import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_stopwatch_app/features/stopwatch/presentation/screens/stopwatch_screen.dart';

void main() {
  testWidgets('renders stopwatch controls', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: StopwatchScreen()),
    );

    expect(find.text('Stopwatch'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
    expect(find.text('Stop'), findsOneWidget);
    expect(find.text('Reset'), findsOneWidget);
  });
}
