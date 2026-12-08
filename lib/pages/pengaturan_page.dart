import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/pengaturan_controller.dart';

/// Halaman Pengaturan untuk menyimpan preferensi pengguna menggunakan GetStorage.
class PengaturanPage extends GetView<PengaturanController> {
  const PengaturanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Icon(Icons.storage_rounded, color: colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Preferensi disimpan otomatis ke penyimpanan lokal (GetStorage) dan tetap bertahan setelah aplikasi ditutup.',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Tampilan & Preferensi',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: colorScheme.outlineVariant),
              ),
              child: Obx(
                () => Column(
                  children: [
                    SwitchListTile(
                      secondary: Icon(
                        controller.isDarkMode.value
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                        color: colorScheme.primary,
                      ),
                      title: const Text('Mode Gelap'),
                      subtitle: Text(
                        controller.isDarkMode.value
                            ? 'Aktif (Tema Gelap)'
                            : 'Nonaktif (Tema Terang)',
                      ),
                      value: controller.isDarkMode.value,
                      onChanged: controller.toggleDarkMode,
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: Icon(
                        Icons.notifications_active_outlined,
                        color: colorScheme.primary,
                      ),
                      title: const Text('Notifikasi Pengingat'),
                      subtitle: Text(
                        controller.isNotifikasiAktif.value
                            ? 'Aktif'
                            : 'Nonaktif',
                      ),
                      value: controller.isNotifikasiAktif.value,
                      onChanged: controller.toggleNotifikasi,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => Card(
                elevation: 0,
                color: colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.45,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Status Tersimpan di GetStorage',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Mode Gelap: ${controller.isDarkMode.value ? "ON" : "OFF"}',
                        style: textTheme.bodyMedium,
                      ),
                      Text(
                        'Notifikasi: ${controller.isNotifikasiAktif.value ? "ON" : "OFF"}',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () async {
                await controller.resetPreferensi();
                Get.snackbar(
                  'Preferensi Direset',
                  'Semua pengaturan dikembalikan ke nilai bawaan.',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              icon: const Icon(Icons.restart_alt_rounded),
              label: const Text('Reset ke Pengaturan Awal'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
