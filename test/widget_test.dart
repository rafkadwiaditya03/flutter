
import 'package:flutter_test/flutter_test.dart';
import 'package:projeck_figma/main.dart'; // Memanggil file utama proyek Anda

void main() {
  testWidgets('StarCoffee app smoke test', (WidgetTester tester) async {
    // DI PERBAIKI: Mengganti MyApp() menjadi StarCoffeeApp()
    await tester.pumpWidget(const StarCoffeeApp());

    // Memverifikasi teks awal aplikasi di halaman utama
    expect(find.text('SтarCoғғee'), findsOneWidget);
    expect(find.text('login'), findsOneWidget);
  });
}