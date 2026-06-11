import 'package:flutter_test/flutter_test.dart';
import 'package:my_flutter_app/main.dart';

void main() {
  testWidgets('navigates across three pages and returns to list page', (
    tester,
  ) async {
    await tester.pumpWidget(const EplTeamApp());

    expect(find.text('Daftar Tim EPL'), findsOneWidget);
    expect(find.text('Arsenal'), findsOneWidget);

    await tester.tap(find.text('Arsenal'));
    await tester.pumpAndSettle();

    expect(find.text('London'), findsOneWidget);
    expect(find.textContaining('Arsenal dikenal'), findsOneWidget);
    expect(find.text('Lihat Trofi Klub'), findsOneWidget);

    await tester.tap(find.byType(TeamLogo).first);
    await tester.pumpAndSettle();

    expect(find.text('Trofi Klub'), findsOneWidget);
    expect(find.text('FA Cup'), findsOneWidget);
    expect(find.text('Kembali ke Daftar'), findsOneWidget);

    await tester.tap(find.text('Kembali ke Daftar'));
    await tester.pumpAndSettle();

    expect(find.text('Daftar Tim EPL'), findsOneWidget);
    expect(find.text('Trofi Klub'), findsNothing);
  });
}
