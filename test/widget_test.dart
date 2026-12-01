import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_facil/main.dart';

void main() {
  testWidgets('rejeita texto curto e mantém QR anterior', (tester) async {
    await tester.pumpWidget(const QrFacilApp());
    await tester.enterText(find.byType(TextField), 'ab');
    await tester.tap(find.text('Gerar QR Code'));
    await tester.pumpAndSettle();
    expect(find.text('Digite pelo menos 3 caracteres.'), findsOneWidget);
    expect(find.text('https://pub.dev/packages/qr_flutter'), findsOneWidget);
  });

  testWidgets('aceita texto de três caracteres', (tester) async {
    await tester.pumpWidget(const QrFacilApp());
    await tester.enterText(find.byType(TextField), 'abc');
    await tester.tap(find.text('Gerar QR Code'));
    await tester.pumpAndSettle();
    expect(find.byWidgetPredicate((w) => w is SelectableText && w.data == 'abc'), findsOneWidget);
  });

  testWidgets('exibe título e botão principal', (tester) async {
    await tester.pumpWidget(const QrFacilApp());

    expect(find.text('QR Fácil'), findsOneWidget);
    expect(find.text('Gerar QR Code'), findsOneWidget);
  });
}
