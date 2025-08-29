import 'package:flutter_application_kasir/model/cart.dart';

class SaleRecord {
  final String id;
  final DateTime waktu;
  final String metodePembayaran;
  final List<Cart> items;
  final int total;

  SaleRecord({
    required this.id,
    required this.waktu,
    required this.metodePembayaran,
    required this.items,
    required this.total,
  });
}

class SalesHistory {
  static final List<SaleRecord> records = [];

  static void add(SaleRecord record) {
    records.insert(0, record); // terbaru di atas
  }

  static void clear() {
    records.clear();
  }
}
