import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_kasir/detail_produk.dart';
import 'package:flutter_application_kasir/model/Produks.dart';

import 'package:image_picker/image_picker.dart';

import '../background_style.dart';
import '../sidebar_app.dart';

class ManajemenProdukPage extends StatefulWidget {
  const ManajemenProdukPage({super.key});

  @override
  State<ManajemenProdukPage> createState() => _ManajemenProdukPageState();
}

class _ManajemenProdukPageState extends State<ManajemenProdukPage> {
  List<Produks> produk = Produks.dummyList;

  String limitText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  Future<void> _editProduk(Produks produk) async {
    final TextEditingController stockController = TextEditingController(
      text: produk.stock.toString(),
    );
    final TextEditingController namaBarangController = TextEditingController(
      text: produk.nama,
    );
    final TextEditingController hargaController = TextEditingController(
      text: produk.harga.toString(),
    );
    final TextEditingController satuanController = TextEditingController(
      text: produk.satuan,
    );
    final TextEditingController kategoriController = TextEditingController(
      text: produk.kategori,
    );
    final TextEditingController deskripsiController = TextEditingController(
      text: produk.deskripsi,
    );
    XFile? imagefile = produk.gambarXfile;

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Edit Barang'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: namaBarangController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Barang',
                      ),
                    ),
                    TextField(
                      controller: stockController,
                      decoration: const InputDecoration(labelText: 'Stock'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: hargaController,
                      decoration: const InputDecoration(labelText: 'Harga'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: satuanController,
                      decoration: const InputDecoration(labelText: 'Satuan'),
                    ),
                    TextField(
                      controller: kategoriController,
                      decoration: const InputDecoration(labelText: 'Kategori'),
                    ),
                    TextField(
                      controller: deskripsiController,
                      decoration: const InputDecoration(labelText: 'Deskripsi'),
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
                      Image.file(
                        File(imagefile!.path),
                        height: 100,
                        width: 100,
                      ),
                  ],
                ),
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
                      'satuan': satuanController.text,
                      'kategori': kategoriController.text,
                      'deskripsi': deskripsiController.text,
                      'id': produk.id,
                      'harga':
                          hargaController.text.isNotEmpty
                              ? int.parse(hargaController.text)
                              : 0,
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
        produk.nama = result['namaBarang'];
        produk.stock = int.parse(result['stock']);
        produk.harga = result['harga'].toInt();
        produk.gambarXfile = result['image'];
        produk.gambarAsset =
            result['image'] != null ? null : produk.gambarAsset;
        produk.satuan = result['satuan'];
        produk.kategori = result['kategori'];
        produk.deskripsi = result['deskripsi'];
      });
    }
  }

  Future<void> _tambahBarang(BuildContext context) async {
    final TextEditingController stockController = TextEditingController();
    final TextEditingController namaBarangController = TextEditingController();
    final TextEditingController hargaController = TextEditingController();
    final TextEditingController satuanController = TextEditingController();
    final TextEditingController kategoriController = TextEditingController();
    final TextEditingController deskripsiController = TextEditingController();
    XFile? imagefile;

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Tambah Barang'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: namaBarangController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Barang',
                      ),
                    ),
                    TextField(
                      controller: stockController,
                      decoration: const InputDecoration(labelText: 'Stock'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: hargaController,
                      decoration: const InputDecoration(labelText: 'Harga'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: satuanController,
                      decoration: const InputDecoration(labelText: 'Satuan'),
                    ),
                    TextField(
                      controller: kategoriController,
                      decoration: const InputDecoration(labelText: 'Kategori'),
                    ),
                    TextField(
                      controller: deskripsiController,
                      decoration: const InputDecoration(labelText: 'Deskripsi'),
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
                      Image.file(
                        File(imagefile!.path),
                        height: 100,
                        width: 100,
                      ),
                  ],
                ),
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
                      'satuan': satuanController.text,
                      'kategori': kategoriController.text,
                      'deskripsi': deskripsiController.text,
                      'id': DateTime.now().millisecondsSinceEpoch.toString(),
                      'harga':
                          hargaController.text.isNotEmpty
                              ? int.parse(hargaController.text)
                              : 0,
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

    if (result != null) {
      setState(() {
        produk.add(
          Produks(
            id: result['id'],
            nama: result['namaBarang'],
            stock: int.parse(result['stock']),
            harga: result['harga'].toInt(),
            gambarXfile: result['image'],
            gambarAsset:
                result['image'] != null ? null : 'assets/images/no_image.png',
            satuan: result['satuan'],
            kategori: result['kategori'],
            deskripsi: result['deskripsi'],
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manajemen Produk'),
        backgroundColor: Colors.blue.shade300,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.post_add_rounded,
              color: Colors.white,
              size: 20,
            ),
            onPressed: () {
              setState(() {
                _tambahBarang(context);
              });
            },
          ),
        ],
      ),
      drawer: SidebarApp(),
      body: Stack(
        children: [
          BackgroundStyle(),

          SafeArea(
            child: ListView.builder(
              itemCount: produk.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 5.0,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: ListTile(
                    leading:
                        produk[index].gambarXfile != null
                            ? Container(
                              clipBehavior: Clip.hardEdge,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Image.file(
                                File(produk[index].gambarXfile!.path),
                                width: 50,
                                height: 50,
                                fit: BoxFit.fill,
                              ),
                            )
                            : Image.asset(
                              produk[index].gambarAsset!,
                              width: 50,
                              height: 50,
                            ),
                    title: Text(
                      produk[index].nama,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    subtitle: Text(
                      'Stock: ${produk[index].stock} ${produk[index].satuan}',
                      style: TextStyle(fontSize: 11),
                    ),
                    trailing: Row(
                      mainAxisSize:
                          MainAxisSize
                              .min, // penting agar tidak mengambil seluruh lebar
                      children: [
                        Container(
                          margin: const EdgeInsets.only(right: 10, top: 5),
                          child: Column(
                            children: [
                              Text(
                                produk[index].kategori,
                                style: const TextStyle(fontSize: 12),
                              ),
                              Text(
                                'Rp ${produk[index].harga}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),
                        // Tombol aksi untuk melihat, mengedit, dan menghapus produk
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: GestureDetector(
                                child: Icon(Icons.visibility, size: 15),
                                onTap:
                                    // pindah ke halaman detail produk
                                    () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => DetailProduk(
                                              produk: produk[index],
                                            ),
                                      ),
                                    ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                child: Icon(Icons.edit, size: 15),
                                onTap: () => _editProduk(produk[index]),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                child: Icon(Icons.delete, size: 15),
                                onTap: () {
                                  setState(() {
                                    produk.removeAt(index);
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
