import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_pertama/main.dart';
import 'package:tugas_pertama/models/user_model.dart';

void main() {
  testWidgets('Menampilkan data UserModel', (WidgetTester tester) async {
    final UserModel testUser = UserModel(
      id: 'TEST-001',
      name: 'Budi Santoso',
      email: null,
      age: 22,
      isActive: false,
    );

    await tester.pumpWidget(MyApp(user: testUser));

    expect(find.text('Nama: Budi Santoso'), findsOneWidget);
    expect(find.text('ID: TEST-001'), findsOneWidget);
    expect(find.text('Email: Tidak tersedia'), findsOneWidget);
    expect(find.text('Umur: 22 tahun'), findsOneWidget);
    expect(find.text('Status: Tidak aktif'), findsOneWidget);
  });
}
