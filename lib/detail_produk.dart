import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_kasir/model/Produks.dart';
import 'package:intl/intl.dart';

class DetailProduk extends StatelessWidget {
  final Produks produk;

  const DetailProduk({super.key, required this.produk});
  String formatRupiah(int number) {
    final formatter = NumberFormat("#,###", "id_ID");
    return formatter.format(number);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Row(
              children: List.generate(10, (index) {
                return Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: Colors.blue.shade50,
                          width: 15,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          SafeArea(
            child: Card(
              elevation: 5.0,
              color: Colors.white,
              margin: const EdgeInsets.only(
                right: 50.0,
                left: 50.0,
                bottom: 150.0,
                top: 100.0,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  produk.gambarXfile?.path != null
                      ? Container(
                        margin: const EdgeInsets.all(20.0),

                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.blue.shade300,
                            strokeAlign: BorderSide.strokeAlignOutside,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Image.file(
                          File(produk.gambarXfile!.path),
                          width: 100,
                          height: 100,
                          fit: BoxFit.fill,
                        ),
                      )
                      : Container(
                        padding: const EdgeInsets.all(20.0),
                        child: Image.asset(
                          produk.gambarAsset ?? 'assets/images/no_image.png',
                          width: 100,
                          height: 100,
                        ),
                      ),

                  Container(
                    margin: const EdgeInsets.only(top: 2.5, bottom: 8.0),
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      produk.nama,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.production_quantity_limits_sharp,
                        color: Colors.blue.shade300,
                      ),
                      const SizedBox(width: 5.0),
                      Text(
                        " ${produk.stock.toString()}",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Icon(Icons.attach_money, color: Colors.blue.shade300),

                      Text(
                        " ${formatRupiah(produk.harga)}",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Icon(Icons.category, color: Colors.blue.shade300),
                      const SizedBox(width: 5.0),
                      Text(
                        " ${produk.kategori}",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Divider(
                    color: Colors.blue.shade100,
                    thickness: 1.5,
                    height: 20,
                  ),
                  Container(
                    margin: const EdgeInsets.all(20.0),
                    child: Text(
                      produk.deskripsi,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.justify,
                      maxLines: 10,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(top: 2.0),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade300,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                      ),
                      child: const Text('Kembali'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
