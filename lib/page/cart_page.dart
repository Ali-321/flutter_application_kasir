// lib/pages/cart_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_kasir/model/sale_record.dart';
import 'package:intl/intl.dart';

import '../model/cart.dart';
import '../model/produks.dart';

enum PaymentMethod { cash, qris, dana, ovo }

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  PaymentMethod _method = PaymentMethod.cash;

  String formatRupiah(int number) {
    final f = NumberFormat("#,###", "id_ID");
    return f.format(number);
  }

  int get totalHarga =>
      Cart.listCart.fold(0, (sum, item) => sum + item.totalHarga);

  void _inc(Produks p) {
    setState(() {
      final i = Cart.listCart.indexWhere((c) => c.produks.id == p.id);
      if (i >= 0) {
        Cart.listCart[i].jumlah++;
        Cart.listCart[i].totalHarga =
            Cart.listCart[i].jumlah * Cart.listCart[i].produks.harga;
      }
    });
  }

  void _dec(Produks p) {
    setState(() {
      final i = Cart.listCart.indexWhere((c) => c.produks.id == p.id);
      if (i >= 0) {
        if (Cart.listCart[i].jumlah > 1) {
          Cart.listCart[i].jumlah--;
          Cart.listCart[i].totalHarga =
              Cart.listCart[i].jumlah * Cart.listCart[i].produks.harga;
        } else {
          Cart.listCart.removeAt(i);
        }
      }
    });
  }

  Future<void> _onPay() async {
    if (Cart.listCart.isEmpty) return;

    final methodText = switch (_method) {
      PaymentMethod.cash => 'Cash',
      PaymentMethod.qris => 'QRIS',
      PaymentMethod.dana => 'Dana',
      PaymentMethod.ovo => 'OVO',
    };

    await showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Konfirmasi Pembayaran'),
            content: Text(
              'Metode: $methodText\nTotal: Rp ${formatRupiah(totalHarga)}\n\nLanjutkan?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal'),
              ),
              FilledButton(
                onPressed: () {
                  SalesHistory.add(
                    SaleRecord(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      waktu: DateTime.now(),
                      metodePembayaran: methodText, // atau 'QRIS'/'Dana'/'OVO'
                      items: List<Cart>.from(Cart.listCart),
                      total: Cart.listCart.fold(0, (s, c) => s + c.totalHarga),
                    ),
                  );

                  Cart.listCart.clear();
                  Navigator.pop(context); // tutup dialog
                  Navigator.pop(context); // kembali
                },
                child: const Text('Bayar'),
              ),
            ],
          ),
    );
    setState(() {});
  }

  // Stepper kecil agar muat 56px di trailing
  Widget _miniStepper({
    required int qty,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
  }) {
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            iconSize: 18,
            icon: const Icon(Icons.remove),
            onPressed: onRemove,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              '$qty',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            iconSize: 18,
            icon: const Icon(Icons.add),
            onPressed: onAdd,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEmpty = Cart.listCart.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body:
          isEmpty
              ? const Center(
                child: Text(
                  'Keranjang masih kosong',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              )
              : Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: Cart.listCart.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final cart = Cart.listCart[i];
                        final p = cart.produks;

                        return Material(
                          color: Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.circular(12),
                          child: ListTile(
                            // tambahkan space vertikal agar nyaman
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(
                                color: Theme.of(context).dividerColor,
                              ),
                            ),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                p.gambarAsset ?? '',
                                width: 56,
                                height: 56,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (_, __, ___) => const SizedBox(
                                      width: 56,
                                      height: 56,
                                      child: Icon(Icons.image_not_supported),
                                    ),
                              ),
                            ),
                            title: Text(
                              p.nama,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Harga: Rp ${formatRupiah(p.harga)}'),
                                Text(
                                  'Subtotal: Rp ${formatRupiah(cart.totalHarga)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            // <<< FIX OVERFLOW: batasi tinggi trailing agar <= tinggi tile
                            trailing: SizedBox(
                              height: 56,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _miniStepper(
                                    qty: cart.jumlah,
                                    onAdd: () => _inc(p),
                                    onRemove: () => _dec(p),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Ringkasan + Metode + Bayar (aman dari notch)
                  SafeArea(
                    top: false,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        border: Border(
                          top: BorderSide(
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Rp ${formatRupiah(totalHarga)}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Metode Pembayaran',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _PayChoiceChip(
                                label: 'Cash',
                                selected: _method == PaymentMethod.cash,
                                onSelected:
                                    () => setState(
                                      () => _method = PaymentMethod.cash,
                                    ),
                              ),
                              _PayChoiceChip(
                                label: 'QRIS',
                                selected: _method == PaymentMethod.qris,
                                onSelected:
                                    () => setState(
                                      () => _method = PaymentMethod.qris,
                                    ),
                              ),
                              _PayChoiceChip(
                                label: 'Dana',
                                selected: _method == PaymentMethod.dana,
                                onSelected:
                                    () => setState(
                                      () => _method = PaymentMethod.dana,
                                    ),
                              ),
                              _PayChoiceChip(
                                label: 'OVO',
                                selected: _method == PaymentMethod.ovo,
                                onSelected:
                                    () => setState(
                                      () => _method = PaymentMethod.ovo,
                                    ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          FilledButton.icon(
                            onPressed: isEmpty ? null : _onPay,
                            icon: const Icon(Icons.payment),
                            label: const Text('Bayar'),
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: const StadiumBorder(),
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

class _PayChoiceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _PayChoiceChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      selectedColor: Theme.of(context).colorScheme.primary,
      labelStyle: TextStyle(
        fontWeight: FontWeight.w600,
        color:
            selected
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
