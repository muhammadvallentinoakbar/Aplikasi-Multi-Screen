import 'dart:io';

import 'package:aplikasi_multi_screen/controllers/list_item_controller.dart';
import 'package:aplikasi_multi_screen/controllers/pengaturan_controller.dart';
import 'package:aplikasi_multi_screen/main.dart';
import 'package:aplikasi_multi_screen/routes/app_pages.dart';
import 'package:aplikasi_multi_screen/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('get_storage_test_');
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
          return tempDir.path;
        });
    await GetStorage.init();
  });

  tearDownAll(() async {
    try {
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    } catch (_) {
      // Pada Windows, handle file GetStorage bisa masih terbuka hingga proses tes selesai.
    }
  });

  setUp(() async {
    Get.reset();
    await GetStorage().erase();
  });

  test('Semua 4 rute terdaftar dan memiliki minimal 2 transisi berbeda', () {
    final routeNames = AppPages.pages.map((p) => p.name).toSet();
    expect(
      routeNames,
      containsAll([
        AppRoutes.home,
        AppRoutes.listItem,
        AppRoutes.detailItem,
        AppRoutes.pengaturan,
      ]),
    );

    final transitions = AppPages.pages
        .map((p) => p.transition)
        .whereType<Transition>()
        .toSet();
    expect(transitions.length, greaterThanOrEqualTo(2));

    final listPage = AppPages.pages.firstWhere(
      (p) => p.name == AppRoutes.listItem,
    );
    expect(listPage.binding, isNotNull);
  });

  testWidgets(
    'Navigasi Home -> List Item (via Binding) -> Detail Item (arguments)',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsOneWidget);
      expect(Get.isRegistered<ListItemController>(), isFalse);

      await tester.tap(find.text('List Item'));
      await tester.pumpAndSettle();

      expect(find.text('List Item'), findsOneWidget);
      expect(Get.isRegistered<ListItemController>(), isTrue);
      expect(find.text('Route Named GetX'), findsOneWidget);

      await tester.tap(find.text('Route Named GetX'));
      await tester.pumpAndSettle();

      expect(find.text('Detail Item'), findsOneWidget);
      expect(find.text('Route Named GetX'), findsOneWidget);
      expect(find.textContaining('getPages'), findsOneWidget);
    },
  );

  testWidgets('Halaman Pengaturan menyimpan Mode Gelap lewat GetStorage', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pengaturan'));
    await tester.pumpAndSettle();

    expect(find.text('Mode Gelap'), findsOneWidget);
    expect(find.text('Mode Gelap: OFF'), findsOneWidget);

    await tester.tap(find.text('Mode Gelap'));
    await tester.pumpAndSettle();

    expect(find.text('Mode Gelap: ON'), findsOneWidget);
    expect(GetStorage().read<bool>(PengaturanController.keyDarkMode), isTrue);

    // Lepas widget tree lama sebelum simulasi buka ulang aplikasi.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();

    // Simulasi buka ulang aplikasi dengan membaca nilai yang sudah tersimpan.
    Get.reset();
    final savedDarkMode =
        GetStorage().read<bool>(PengaturanController.keyDarkMode) ?? false;
    await tester.pumpWidget(MyApp(initialDarkMode: savedDarkMode));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pengaturan'));
    await tester.pumpAndSettle();
    expect(find.text('Mode Gelap: ON'), findsOneWidget);
  });
}
