import 'package:flutter_test/flutter_test.dart';
import 'package:kantin_kampus_sqlite/main.dart';

void main() {
  testWidgets('Aplikasi Kantin Kampus dapat dibuka', (tester) async {
    await tester.pumpWidget(const KantinKampusApp());

    await tester.pump();

    expect(find.text('Produk'), findsOneWidget);
  });
}
