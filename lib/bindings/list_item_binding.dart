import 'package:get/get.dart';

import '../controllers/list_item_controller.dart';

/// Binding khusus untuk halaman List Item agar controller terhubung otomatis via GetPage.
class ListItemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListItemController>(() => ListItemController());
  }
}
