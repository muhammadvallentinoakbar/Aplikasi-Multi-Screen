import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/item_model.dart';
import '../routes/app_routes.dart';

/// Controller untuk mengelola daftar item, filter kategori, dan navigasi ke Detail Item.
class ListItemController extends GetxController {
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'Semua'.obs;

  final List<String> categories = const [
    'Semua',
    'Navigasi',
    'State & DI',
    'Storage',
    'UI & Animasi',
  ];

  final RxList<ItemModel> items = <ItemModel>[
    const ItemModel(
      id: 'ITM-01',
      nama: 'Route Named GetX',
      deskripsi:
          'Mendaftarkan seluruh halaman aplikasi secara terpusat di getPages menggunakan GetPage agar perpindahan antarlayar lebih rapi, konsisten, dan mudah dikelola.',
      kategori: 'Navigasi',
      icon: Icons.alt_route_rounded,
    ),
    const ItemModel(
      id: 'ITM-02',
      nama: 'Passing Data Arguments',
      deskripsi:
          'Mengirim data seperti nama dan deskripsi item dari List Item menuju Detail Item memakai Get.toNamed() dengan parameter arguments.',
      kategori: 'Navigasi',
      icon: Icons.send_rounded,
    ),
    const ItemModel(
      id: 'ITM-03',
      nama: 'Transisi Halaman Kustom',
      deskripsi:
          'Mengatur animasi perpindahan layar yang berbeda pada setiap GetPage, misalnya Transition.rightToLeft, Transition.fadeIn, dan Transition.downToUp.',
      kategori: 'UI & Animasi',
      icon: Icons.animation_rounded,
    ),
    const ItemModel(
      id: 'ITM-04',
      nama: 'GetX Bindings Otomatis',
      deskripsi:
          'Menghubungkan controller ke halaman secara otomatis lewat parameter binding pada GetPage dengan Get.lazyPut, tanpa memanggil Get.put secara manual di widget.',
      kategori: 'State & DI',
      icon: Icons.hub_rounded,
    ),
    const ItemModel(
      id: 'ITM-05',
      nama: 'GetStorage Lokal',
      deskripsi:
          'Menyimpan preferensi sederhana seperti Mode Gelap (on/off) ke penyimpanan lokal perangkat sehingga pengaturan tetap bertahan meski aplikasi ditutup.',
      kategori: 'Storage',
      icon: Icons.storage_rounded,
    ),
    const ItemModel(
      id: 'ITM-06',
      nama: 'Reactive State (Obx)',
      deskripsi:
          'Memperbarui tampilan widget secara otomatis dan efisien setiap kali variabel reaktif (.obs) di dalam GetxController berubah nilainya.',
      kategori: 'State & DI',
      icon: Icons.bolt_rounded,
    ),
  ].obs;

  /// Mengembalikan daftar item yang telah difilter berdasarkan kata kunci dan kategori.
  List<ItemModel> get filteredItems {
    final query = searchQuery.value.trim().toLowerCase();
    final category = selectedCategory.value;

    return items.where((item) {
      final matchesCategory = category == 'Semua' || item.kategori == category;
      final matchesQuery =
          query.isEmpty ||
          item.nama.toLowerCase().contains(query) ||
          item.deskripsi.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void updateSearchQuery(String value) {
    searchQuery.value = value;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  /// Pindah ke halaman Detail Item menggunakan Get.toNamed sambil mengirim arguments.
  void bukaDetail(ItemModel item) {
    Get.toNamed(AppRoutes.detailItem, arguments: item.toArguments());
  }
}
