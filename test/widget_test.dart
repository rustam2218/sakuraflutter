import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sakuraplants/main.dart';

void main() {
  testWidgets('App starts', (WidgetTester tester) async {
    // Исправлено с MyApp на SakuraPlantsApp
    await tester.pumpWidget(const SakuraPlantsApp());

    // Проверка наличия текста
    expect(find.text('🌱 SakuraPlants'), findsOneWidget);
  });
}
