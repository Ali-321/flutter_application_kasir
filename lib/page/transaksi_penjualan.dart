import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_kasir/page/cart_page.dart';
import 'package:intl/intl.dart';

import '../model/produks.dart';
import '../model/cart.dart';
import '../sidebar_app.dart';

class TransaksiPenjualan extends StatefulWidget {
  const TransaksiPenjualan({super.key});

  @override
  State<TransaksiPenjualan> createState() => _TransaksiPenjualanState();
}

class _TransaksiPenjualanState extends State<TransaksiPenjualan> {
  String? selectedKategori; // null = tampilkan semua
  final _rng = Random();

  String formatRupiah(int number) {
    final formatter = NumberFormat("#,###", "id_ID");
    return formatter.format(number);
  }

  // === FAVORITE ===
  void _toggleFavorite(Produks p) {
    setState(() => p.favorit = !(p.favorit == true));
  }

  // === CART ===
  String _genCartId() =>
      'C${DateTime.now().microsecondsSinceEpoch}${_rng.nextInt(1000)}';

  int get cartItemCount =>
      Cart.listCart.length; // total jumlah barang tidak sejenis

  int _qtyInCart(Produks p) {
    final i = Cart.listCart.indexWhere((c) => c.produks.id == p.id);
    return i >= 0 ? Cart.listCart[i].jumlah : 0;
  }

  void _inc(Produks p) {
    setState(() {
      final i = Cart.listCart.indexWhere((c) => c.produks.id == p.id);
      if (i >= 0) {
        Cart.listCart[i].jumlah += 1;
        Cart.listCart[i].totalHarga =
            Cart.listCart[i].jumlah * Cart.listCart[i].produks.harga;
      } else {
        Cart.listCart.add(
          Cart(id: _genCartId(), produks: p, jumlah: 1, totalHarga: p.harga),
        );
      }
    });
  }

  void _dec(Produks p) {
    setState(() {
      final i = Cart.listCart.indexWhere((c) => c.produks.id == p.id);
      if (i >= 0) {
        if (Cart.listCart[i].jumlah > 1) {
          Cart.listCart[i].jumlah -= 1;
          Cart.listCart[i].totalHarga =
              Cart.listCart[i].jumlah * Cart.listCart[i].produks.harga;
        } else {
          Cart.listCart.removeAt(i);
        }
      }
    });
  }

  Widget _qtyStepper(Produks p, {double height = 32}) {
    final qty = _qtyInCart(p);
    if (qty <= 0) {
      return IconButton.filledTonal(
        tooltip: 'Tambah ke keranjang',
        onPressed: () => _inc(p),
        icon: const Icon(Icons.add),
        style: IconButton.styleFrom(
          fixedSize: Size(height, height),
          shape: const CircleBorder(),
        ),
      );
    }
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.remove),
            onPressed: () => _dec(p),
          ),
          const SizedBox(width: 6),
          Text('$qty', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 6),
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.add),
            onPressed: () => _inc(p),
          ),
        ],
      ),
    );
  }

  // Kontrol pojok kanan-bawah untuk card favorit:
  // jika qty==0 → tombol +, kalau >0 → stepper kompak
  Widget _bottomRightControl(Produks p) {
    final qty = _qtyInCart(p);
    return qty == 0 ? _qtyStepper(p, height: 40) : _qtyStepper(p, height: 34);
  }

  @override
  Widget build(BuildContext context) {
    // Kategori unik
    final semuaKategori =
        Produks.dummyList.map((e) => e.kategori).toSet().toList();

    // Daftar tampil (filter kategori)
    final listTampil =
        Produks.dummyList
            .where(
              (p) => selectedKategori == null || p.kategori == selectedKategori,
            )
            .toList();

    // Daftar favorit (favorit == true)
    final listFavMenu =
        Produks.dummyList.where((p) => p.favorit == true).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi Penjualan'),
        backgroundColor: Colors.blue.shade300,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CartPage()),
                    );
                  },
                  icon: const Icon(Icons.shopping_cart_outlined),
                ),
                if (cartItemCount > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(minWidth: 18),
                      child: Text(
                        '$cartItemCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      drawer: const SidebarApp(),

      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // === SECTION: Menu Favorite (muncul bila ada)
            SliverVisibility(
              visible: listFavMenu.isNotEmpty,
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        "Menu Favorite",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(
                      height: 280, // tinggi aman untuk kontrol pojok
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        scrollDirection: Axis.horizontal,
                        itemCount: listFavMenu.length,
                        itemBuilder: (context, index) {
                          final p = listFavMenu[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: Card(
                              elevation: 1.5,
                              surfaceTintColor: Colors.transparent,
                              shadowColor: Colors.black12,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: SizedBox(
                                width: 160,
                                height: 230,
                                child: Stack(
                                  children: [
                                    // Konten utama (beri ruang bawah supaya tidak ketimpa kontrol)
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        8,
                                        8,
                                        8,
                                        8 + 48, // ruang untuk kontrol
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          AspectRatio(
                                            aspectRatio: 1,
                                            child: Image.asset(
                                              p.gambarAsset!,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            p.nama,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            "Rp ${formatRupiah(p.harga)}",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                          // (Tidak ada stepper di sini lagi)
                                        ],
                                      ),
                                    ),

                                    // Hati (favorit) di pojok kanan-atas
                                    Positioned(
                                      top: 6,
                                      right: 6,
                                      child: IconButton(
                                        tooltip: 'Favorit',
                                        onPressed: () => _toggleFavorite(p),
                                        icon: const Icon(
                                          Icons.favorite,
                                          color: Colors.red,
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 40,
                                          minHeight: 40,
                                        ),
                                      ),
                                    ),

                                    // KONTROL POJOK KANAN-BAWAH: + atau stepper
                                    Positioned(
                                      right: 8,
                                      bottom: 8,
                                      child: _bottomRightControl(p),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const Divider(thickness: 2),
                  ],
                ),
              ),
            ),

            // === HEADER KATEGORI: PINNED
            SliverPersistentHeader(
              pinned: true,
              delegate: _KategoriHeaderDelegate(
                minHeight: 56,
                maxHeight: 56,
                child: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  alignment: Alignment.centerLeft,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: semuaKategori.length + 1, // +1 untuk "Semua"
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, i) {
                      final label = i == 0 ? 'Semua' : semuaKategori[i - 1];
                      final aktif =
                          (i == 0 && selectedKategori == null) ||
                          (i > 0 && selectedKategori == semuaKategori[i - 1]);

                      return TextButton(
                        onPressed: () {
                          setState(() {
                            selectedKategori =
                                (i == 0) ? null : semuaKategori[i - 1];
                          });
                        },
                        style: TextButton.styleFrom(
                          backgroundColor:
                              aktif
                                  ? Colors.blue.shade300
                                  : Colors.blue.shade100,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        child: Text(label),
                      );
                    },
                  ),
                ),
              ),
            ),

            // === LIST PRODUK
            SliverList.builder(
              itemCount: listTampil.length,
              itemBuilder: (context, index) {
                final p = listTampil[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      children: [
                        Image.asset(
                          p.gambarAsset!,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        ),
                        Positioned(
                          right: 4,
                          top: 4,
                          child: InkWell(
                            onTap: () => _toggleFavorite(p),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.black45,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                (p.favorit == true)
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  title: Text(
                    p.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text("Rp ${formatRupiah(p.harga)}"),
                  trailing: _qtyStepper(p, height: 32),
                  onTap: () {
                    
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Delegate untuk SliverPersistentHeader (kategori lengket)
class _KategoriHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _KategoriHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Material(elevation: overlapsContent ? 2 : 0, child: child);
  }

  @override
  bool shouldRebuild(covariant _KategoriHeaderDelegate oldDelegate) {
    return oldDelegate.minHeight != minHeight ||
        oldDelegate.maxHeight != maxHeight ||
        oldDelegate.child != child;
  }
}
