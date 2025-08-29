import 'package:image_picker/image_picker.dart';

class Produks {
  String id;
  String nama;
  int stock;
  int harga;
  bool? favorit;
  XFile? gambarXfile;
  String? gambarAsset;
  String satuan;
  String kategori;
  String deskripsi;

  Produks({
    required this.nama,
    required this.stock,
    required this.harga,
    this.favorit,
    this.gambarXfile,
    this.gambarAsset,
    required this.satuan,
    required this.kategori,
    required this.deskripsi,
    required this.id,
  });

  static List<Produks> dummyList = [
    Produks(
      id: '1',
      nama: 'Teaboba',
      favorit: false,
      stock: 25,
      harga: 18000,
      gambarXfile: null,
      gambarAsset: 'assets/images/Teaboba.png',
      satuan: 'cup',
      kategori: 'Minuman',
      deskripsi:
          'Minuman teh segar dengan topping boba kenyal, manis dan menyegarkan. Cocok dinikmati saat santai atau bersama teman.',
    ),
    Produks(
      id: '2',
      nama: 'Banana Chicken',
      favorit: false,
      stock: 15,
      harga: 25000,
      gambarXfile: null,
      gambarAsset: 'assets/images/bananaChiken.png',
      satuan: 'porsi',
      kategori: 'Makanan',
      deskripsi:
          'Ayam goreng crispy disajikan dengan saus pisang yang unik dan lezat. Rasanya gurih, manis, dan bikin penasaran.',
    ),
    Produks(
      id: '3',
      nama: 'Dimsum',
      favorit: false,
      stock: 40,
      harga: 22000,
      gambarXfile: null,
      gambarAsset: 'assets/images/dimsum.png',
      satuan: 'box',
      kategori: 'Makanan',
      deskripsi:
          'Dimsum isi ayam dan udang, dikukus hingga matang dan disajikan hangat. Cocok untuk camilan atau makan bersama keluarga.',
    ),
    Produks(
      id: '4',
      nama: 'Paha Ayam Goreng',
      favorit: false,
      stock: 30,
      harga: 17000,
      gambarXfile: null,
      gambarAsset: 'assets/images/pahaayam.png',
      satuan: 'pcs',
      kategori: 'Makanan',
      deskripsi:
          'Paha ayam goreng renyah dengan bumbu khas, cocok untuk makan siang atau makan malam. Rasanya gurih dan lezat.',
    ),
    Produks(
      id: '5',
      nama: 'Matcha Boba',
      favorit: false,
      stock: 20,
      harga: 20000,
      gambarXfile: null,
      gambarAsset: 'assets/images/machaBoba.png',
      satuan: 'cup',
      kategori: 'Minuman',
      deskripsi:
          'Minuman matcha dengan boba kenyal, rasa creamy dan segar. Nikmati sensasi matcha asli dengan topping boba favorit.',
    ),
    Produks(
      id: '6',
      nama: 'Teaboba Large',
      favorit: false,
      stock: 10,
      harga: 22000,
      gambarXfile: null,
      gambarAsset: 'assets/images/Teaboba.png',
      satuan: 'cup',
      kategori: 'Minuman',
      deskripsi:
          'Teaboba ukuran besar dengan lebih banyak boba dan teh. Pilihan tepat untuk kamu yang ingin porsi ekstra.',
    ),
    Produks(
      id: '7',
      nama: 'Banana Chicken Spicy',
      favorit: false,
      stock: 12,
      harga: 27000,
      gambarXfile: null,
      gambarAsset: 'assets/images/bananaChiken.png',
      satuan: 'porsi',
      kategori: 'Makanan',
      deskripsi:
          'Banana chicken dengan saus pedas, cocok untuk pecinta pedas. Sensasi gurih, manis, dan pedas dalam satu porsi.',
    ),
    Produks(
      id: '8',
      nama: 'Dimsum Seafood',
      favorit: false,
      stock: 18,
      harga: 25000,
      gambarXfile: null,
      gambarAsset: 'assets/images/dimsum.png',
      satuan: 'box',
      kategori: 'Makanan',
      deskripsi:
          'Dimsum isi seafood, gurih dan nikmat. Disajikan hangat dengan saus spesial, cocok untuk makan bersama keluarga.',
    ),
    Produks(
      id: '9',
      nama: 'Paha Ayam BBQ',
      favorit: false,
      stock: 22,
      harga: 19000,
      gambarXfile: null,
      gambarAsset: 'assets/images/pahaayam.png',
      satuan: 'pcs',
      kategori: 'Makanan',
      deskripsi:
          'Paha ayam goreng dengan saus BBQ spesial, rasa gurih dan manis. Cocok untuk makan siang atau makan malam bersama teman.',
    ),
    Produks(
      id: '10',
      nama: 'Matcha Boba Extra',
      favorit: false,
      stock: 8,
      harga: 23000,
      gambarXfile: null,
      gambarAsset: 'assets/images/machaBoba.png',
      satuan: 'cup',
      kategori: 'Minuman',
      deskripsi:
          'Matcha boba dengan ekstra topping boba dan cream, rasa lebih creamy dan nikmat. Pilihan favorit untuk pecinta matcha.',
    ),
    Produks(
      id: '11',
      nama: 'Matcha Boba Extra',
      favorit: true,
      stock: 8,
      harga: 23000,
      gambarXfile: null,
      gambarAsset: 'assets/images/machaBoba.png',
      satuan: 'cup',
      kategori: 'Cemilan',
      deskripsi:
          'Matcha boba dengan ekstra topping boba dan cream, rasa lebih creamy dan nikmat. Pilihan favorit untuk pecinta matcha.',
    ),
  ];
}
