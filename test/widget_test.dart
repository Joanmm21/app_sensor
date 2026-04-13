import 'package:flutter_test/flutter_test.dart';
import 'package:app_sensor/main.dart';

void main() {
  testWidgets('Sensor AR Smoke Test', (WidgetTester tester) async {
    // Construye nuestra app y dispara un frame.
    // Cambiamos MyApp() por SensorARApp()
    await tester.pumpWidget(const SensorARApp());

    // Verifica que aparezca el título de tu panel
    expect(find.text('MONITOREO EN TIEMPO REAL'), findsOneWidget);
  });
}