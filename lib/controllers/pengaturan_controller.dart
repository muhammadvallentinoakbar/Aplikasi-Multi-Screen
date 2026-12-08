import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Controller untuk mengelola dan menyimpan preferensi aplikasi menggunakan GetStorage.
class PengaturanController extends GetxController {
  PengaturanController({GetStorage? storage})
    : _storage = storage ?? GetStorage();

  static const String keyDarkMode = 'isDarkMode';
  static const String keyNotifikasi = 'isNotifikasiAktif';

  final GetStorage _storage;

  final RxBool isDarkMode = false.obs;
  final RxBool isNotifikasiAktif = true.obs;

  @override
  void onInit() {
    super.onInit();
    _muatPreferensi();
  }

  void _muatPreferensi() {
    isDarkMode.value = _storage.read<bool>(keyDarkMode) ?? false;
    isNotifikasiAktif.value = _storage.read<bool>(keyNotifikasi) ?? true;
  }

  /// Mengubah status Mode Gelap, menyimpannya ke GetStorage, dan memperbarui tema aktif.
  Future<void> toggleDarkMode(bool value) async {
    isDarkMode.value = value;
    await _storage.write(keyDarkMode, value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  /// Mengubah status notifikasi dan menyimpannya ke GetStorage.
  Future<void> toggleNotifikasi(bool value) async {
    isNotifikasiAktif.value = value;
    await _storage.write(keyNotifikasi, value);
  }

  /// Mengembalikan seluruh preferensi ke nilai bawaan.
  Future<void> resetPreferensi() async {
    await toggleDarkMode(false);
    await toggleNotifikasi(true);
  }
}
