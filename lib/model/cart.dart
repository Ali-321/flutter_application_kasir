import 'package:flutter_application_kasir/model/produks.dart';

class Cart {
  String id;
  Produks produks;
  int jumlah;
  int totalHarga;
  Cart({
    required this.id,
    required this.produks,
    required this.jumlah,
    required this.totalHarga,
  });

  static List<Cart> listCart = [];
}
