import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mybookcase/app/app.dart';

void main() {
  testWidgets('Нижняя навигация переключает разделы', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyBookcaseApp()));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu_book));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Книги'), findsOneWidget);
  });
}
