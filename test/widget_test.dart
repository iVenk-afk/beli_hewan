import 'package:beli_hewan/Beranda.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

  void main() {
  testWidgets('Python Men Store UI Test', (WidgetTester tester) async {
  await tester.pumpWidget(const MyApp()); 
  expect(find.text('PythonMen'), findsWidgets);
  expect(find.text('Daftar Kategori'), findsOneWidget);
  expect(find.byIcon(Icons.shopping_cart_outlined), findsOneWidget);
  await tester.tap(find.byIcon(Icons.menu));
  await tester.pumpAndSettle();   
  expect(find.text('Home'), findsOneWidget);
}
  );
}