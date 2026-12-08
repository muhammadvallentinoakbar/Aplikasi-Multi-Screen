import 'package:flutter/material.dart';

/// Model data untuk item yang ditampilkan pada halaman List Item dan Detail Item.
class ItemModel {
  const ItemModel({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.kategori,
    required this.icon,
  });

  final String id;
  final String nama;
  final String deskripsi;
  final String kategori;
  final IconData icon;

  /// Mengonversi data item menjadi Map untuk dikirim lewat Get.toNamed arguments.
  Map<String, dynamic> toArguments() {
    return {
      'id': id,
      'nama': nama,
      'deskripsi': deskripsi,
      'kategori': kategori,
      'icon': icon,
    };
  }
}
