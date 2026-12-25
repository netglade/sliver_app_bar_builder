import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sliver_app_bar_builder/sliver_app_bar_builder.dart';

void main() {
  const leadingKey = Key('leading-action');
  const trailingKey = Key('trailing-action');

  Widget buildTestApp(TextDirection textDirection) {
    return MaterialApp(
      home: Directionality(
        textDirection: textDirection,
        child: Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBarBuilder(
                barHeight: 56,
                pinned: true,
                leadingActions: [
                  (_, __, ___, ____) => const SizedBox(key: leadingKey, width: 48, height: 48),
                ],
                trailingActions: [
                  (_, __, ___, ____) => const SizedBox(key: trailingKey, width: 48, height: 48),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  testWidgets('places leading on left and trailing on right in LTR', (tester) async {
    await tester.pumpWidget(buildTestApp(TextDirection.ltr));

    final viewportWidth = tester.getSize(find.byType(Scaffold)).width;
    final leadingRect = tester.getRect(find.byKey(leadingKey));
    final trailingRect = tester.getRect(find.byKey(trailingKey));

    expect(leadingRect.left, 0);
    expect(trailingRect.right, viewportWidth);
    expect(leadingRect.left, lessThan(trailingRect.left));
  });

  testWidgets('places leading on right and trailing on left in RTL', (tester) async {
    await tester.pumpWidget(buildTestApp(TextDirection.rtl));

    final viewportWidth = tester.getSize(find.byType(Scaffold)).width;
    final leadingRect = tester.getRect(find.byKey(leadingKey));
    final trailingRect = tester.getRect(find.byKey(trailingKey));

    expect(leadingRect.right, viewportWidth);
    expect(trailingRect.left, 0);
    expect(leadingRect.left, greaterThan(trailingRect.left));
  });
}
