import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leminhtts_admin/main.dart';

void main() {
  testWidgets('App renders PIN lock screen with branding', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const LeMinhTTSAdminApp());

    expect(find.text('Admin Le Minh TTS'), findsOneWidget);
    expect(find.text('Nhập mã PIN Admin để truy cập'), findsOneWidget);
  });
}
