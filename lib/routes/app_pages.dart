import 'package:get/get.dart';

import '../bindings/list_item_binding.dart';
import '../bindings/pengaturan_binding.dart';
import '../pages/detail_item_page.dart';
import '../pages/home_page.dart';
import '../pages/list_item_page.dart';
import '../pages/pengaturan_page.dart';
import 'app_routes.dart';

/// Daftar seluruh rute GetX beserta transisi halaman dan binding masing-masing.
abstract class AppPages {
  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.listItem,
      page: () => const ListItemPage(),
      binding: ListItemBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: AppRoutes.detailItem,
      page: () => const DetailItemPage(),
      transition: Transition.zoom,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage(
      name: AppRoutes.pengaturan,
      page: () => const PengaturanPage(),
      binding: PengaturanBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 350),
    ),
  ];
}
