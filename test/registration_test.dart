import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab12_registration/main.dart';
import 'package:lab12_registration/rules.dart';

// id, hours, final semester, approval, expected
const cases = [
  ('TC01', 15, false, false, true),
  ('TC02', 11, false, false, false),
  ('TC03', 12, false, false, true),
  ('TC04', 13, false, false, true),
  ('TC05', 17, false, false, true),
  ('TC06', 18, false, false, true),
  ('TC07', 19, false, false, false),
  ('TC08', 9, true, true, true),
  ('TC09', 9, true, false, false),
  ('TC10', 9, false, true, false),
];

void main() {
  for (final (id, hours, isFinal, approval, expected) in cases) {
    test('$id unit', () {
      expect(isAllowed(hours, isFinal, approval), expected);
    });

    testWidgets('$id widget', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: RegistrationPage()));
      await tester.enterText(find.byKey(const Key('hours')), '$hours');
      if (isFinal) await tester.tap(find.text('Final-semester student'));
      if (approval) await tester.tap(find.text('Advisor approval'));
      await tester.tap(find.text('Register'));
      await tester.pump();
      expect(find.text(expected ? 'Accepted' : 'Rejected'), findsOneWidget);
    });
  }
}
