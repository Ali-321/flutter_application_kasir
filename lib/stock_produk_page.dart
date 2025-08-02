import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class StockProdukPage extends StatefulWidget {
  const StockProdukPage({super.key});

  @override
  State<StockProdukPage> createState() => _StockProdukPageState();
}

class _StockProdukPageState extends State<StockProdukPage> {
  XFile? image;
  String? namaBarang;
  int? stock;

  Future<void> _tambahBarang(BuildContext context) async {
    final TextEditingController stockController = TextEditingController();
    final TextEditingController namaBarangController = TextEditingController();
    XFile? imagefile;

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Tambah Barang'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: namaBarangController,
                    decoration: const InputDecoration(labelText: 'Nama Barang'),
                  ),
                  TextField(
                    controller: stockController,
                    decoration: const InputDecoration(labelText: 'Stock'),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () async {
                      final ImagePicker picker = ImagePicker();
                      final picked = await picker.pickImage(
                        source: ImageSource.gallery,
                      );
                      if (picked != null) {
                        setState(() {
                          imagefile = picked;
                        });
                      }
                    },
                    child: const Text('Pilih Gambar'),
                  ),
                  const SizedBox(height: 10),
                  if (imagefile != null)
                    Image.file(File(imagefile!.path), height: 100, width: 100),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop({
                      'image': imagefile,
                      'namaBarang': namaBarangController.text,
                      'stock': stockController.text,
                    });
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );

    // Perbarui state halaman utama setelah dialog ditutup
    if (result != null) {
      setState(() {
        image = result['image'];
        namaBarang = result['namaBarang'];
        stock = int.tryParse(result['stock']) ?? 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Barang'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            color: Colors.amber,
            child: Center(
              child:
                  image != null
                      ? Image.file(File(image!.path), height: 100, width: 100)
                      : const Text('Tidak ada gambar yang dipilih'),
            ),
          ),
          Text(
            namaBarang ?? 'Nama Barang tidak tersedia',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            stock.toString(),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _tambahBarang(context),
        tooltip: 'Tambah Barang',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class Barang {
  String namaBarang;
  int stock;
  XFile? image;

  Barang({required this.namaBarang, required this.stock, this.image});
}
