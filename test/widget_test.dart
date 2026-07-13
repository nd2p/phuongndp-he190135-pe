import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:user_manager_exam_standard/main.dart';

void main() {
  testWidgets('User manager app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: UserManagerApp()));
    await tester.pumpAndSettle();

    // Verify that initial users are rendered
    expect(find.text('Nguyễn Văn A'), findsOneWidget);
    expect(find.text('Trần Thị B'), findsOneWidget);

    // Verify input form fields are present
    expect(find.byKey(const Key('input_fullname')), findsOneWidget);
    expect(find.byKey(const Key('input_email')), findsOneWidget);
    expect(find.byKey(const Key('input_avatar')), findsOneWidget);
    expect(find.byKey(const Key('btn_add_user')), findsOneWidget);

    // Tap to open selection dialog
    await tester.tap(find.byKey(const Key('input_avatar')));
    await tester.pumpAndSettle();

    // Tap to select ava1.webp in the dialog
    await tester.tap(find.byKey(const Key('dialog_select_avatar_ava1')));
    await tester.pumpAndSettle();

    // Verify the TextFormField controller has been updated
    final avatarFieldFinder = find.byKey(const Key('input_avatar'));
    final TextField avatarField = tester.widget<TextField>(
      find.descendant(
        of: avatarFieldFinder,
        matching: find.byType(TextField),
      ),
    );
    expect(avatarField.controller?.text, 'assets/ava1.webp');
  });
}
