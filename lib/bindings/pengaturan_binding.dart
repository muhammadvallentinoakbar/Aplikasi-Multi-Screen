import 'package:get/get.dart';

import '../controllers/pengaturan_controller.dart';

/// Binding untuk halaman Pengaturan.
class PengaturanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PengaturanController>(() => PengaturanController());
  }
}
