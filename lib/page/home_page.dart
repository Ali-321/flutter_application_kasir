import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../model/cart.dart';
import '../model/sale_record.dart';
import '../model/produks.dart';

import 'cart_page.dart';
import 'history_page.dart';
import 'manajemen_produk_page.dart';
import 'transaksi_penjualan.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // ======= Helpers =======
  String _fmtDateLong(DateTime d) {
    try {
      return DateFormat("EEEE, d MMMM yyyy", "id_ID").format(d);
    } catch (_) {
      return DateFormat.yMMMMEEEEd().format(d);
    }
  }

  String _fmtRp(int n) {
    try {
      return NumberFormat("#,###", "id_ID").format(n);
    } catch (_) {
      return NumberFormat.decimalPattern().format(n);
    }
  }

  String _dayShort(DateTime d) {
    try {
      return DateFormat('E', 'id_ID').format(d);
    } catch (_) {
      return DateFormat('E').format(d);
    }
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  int _cartQty() => Cart.listCart.fold<int>(0, (sum, it) => sum + it.jumlah);

  // data “hari ini”
  ({int trx, int revenue, int qty, Produks? topProduct}) _todayStats() {
    final today = DateTime.now();
    final todays =
        SalesHistory.records.where((r) => _isSameDay(r.waktu, today)).toList();

    final trx = todays.length;
    final revenue = todays.fold<int>(0, (s, r) => s + r.total);
    final qty = todays.fold<int>(
      0,
      (s, r) => s + r.items.fold<int>(0, (ss, it) => ss + it.jumlah),
    );

    // hitung produk terlaris hari ini
    final Map<Produks, int> hitung = {};
    for (final r in todays) {
      for (final it in r.items) {
        hitung.update(
          it.produks,
          (v) => v + it.jumlah,
          ifAbsent: () => it.jumlah,
        );
      }
    }
    Produks? top;
    int maxQty = 0;
    hitung.forEach((prod, q) {
      if (q > maxQty) {
        maxQty = q;
        top = prod;
      }
    });

    return (trx: trx, revenue: revenue, qty: qty, topProduct: top);
  }

  // 7 hari terakhir untuk mini chart
  List<({DateTime day, int total})> _weeklyTotals() {
    final now = DateTime.now();
    final start = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 6));
    final buckets = <DateTime, int>{};

    for (int i = 0; i < 7; i++) {
      final d = start.add(Duration(days: i));
      buckets[d] = 0;
    }
    for (final r in SalesHistory.records) {
      final d = DateTime(r.waktu.year, r.waktu.month, r.waktu.day);
      if (d.isBefore(start) ||
          d.isAfter(DateTime(now.year, now.month, now.day))) {
        continue;
      }
      buckets[d] = (buckets[d] ?? 0) + r.total;
    }
    return buckets.entries.map((e) => (day: e.key, total: e.value)).toList()
      ..sort((a, b) => a.day.compareTo(b.day));
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final s = _todayStats();
    final weekly = _weeklyTotals();
    final maxWeekly =
        weekly.isEmpty
            ? 0
            : weekly.map((e) => e.total).reduce((a, b) => a > b ? a : b);

    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        children: [
          // Header / Salam
          Card(
            elevation: 0,
            color: Theme.of(
              context,
            ).colorScheme.primaryContainer.withGreen(255),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.store_mall_directory_outlined, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Halo 👋',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          'Hari ini: ${_fmtDateLong(today)}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Ringkasan Hari Ini
          Text(
            'Ringkasan Hari Ini',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _StatCard(title: 'Transaksi', value: '${s.trx}'),
              const SizedBox(width: 8),
              _StatCard(title: 'Pendapatan', value: 'Rp ${_fmtRp(s.revenue)}'),
              const SizedBox(width: 8),
              _StatCard(title: 'Qty Terjual', value: '${s.qty}'),
            ],
          ),
          const SizedBox(height: 8),
          _LarisCard(
            productName: s.topProduct?.nama ?? '-',
            priceText:
                s.topProduct != null ? 'Rp ${_fmtRp(s.topProduct!.harga)}' : '',
            imageAsset: s.topProduct?.gambarAsset,
          ),

          const SizedBox(height: 16),

          // Ringkasan 7 Hari (mini chart)
          Text(
            '7 Hari Terakhir',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: SizedBox(
              height: 160,
              child: _MiniWeeklyChart(
                data: weekly,
                maxValue: maxWeekly,
                fmtValue: (v) => _fmtRp(v),
                fmtDay: (d) => _dayShort(d),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Quick Actions
          Text(
            'Akses Cepat',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _QuickAction(
                icon: Icons.point_of_sale,
                label: 'Transaksi Baru',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const TransaksiPenjualan(),
                    ),
                  );
                },
              ),
              _QuickAction(
                icon: Icons.shopping_cart_outlined,
                label:
                    _cartQty() > 0 ? 'Keranjang (${_cartQty()})' : 'Keranjang',
                onTap: () async {
                  await Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => const CartPage()));
                  (context as Element).markNeedsBuild();
                },
              ),
              _QuickAction(
                icon: Icons.history,
                label: 'History',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const HistoryPage()),
                  );
                },
              ),
              _QuickAction(
                icon: Icons.inventory_2_outlined,
                label: 'Manajemen produk',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ManajemenProdukPage()),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ====== Small reusable widgets ======

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

class _LarisCard extends StatelessWidget {
  final String productName;
  final String priceText;
  final String? imageAsset;
  const _LarisCard({
    required this.productName,
    required this.priceText,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child:
                imageAsset == null || imageAsset!.isEmpty
                    ? Container(
                      width: 56,
                      height: 56,
                      color: Colors.black12,
                      child: const Icon(Icons.local_fire_department_outlined),
                    )
                    : Image.asset(
                      imageAsset!,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Produk Terlaris Hari Ini',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
                Text(
                  productName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                if (priceText.isNotEmpty)
                  Text(priceText, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 12 * 3) / 2, // 2 kolom
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniWeeklyChart extends StatelessWidget {
  final List<({DateTime day, int total})> data;
  final int maxValue;
  final String Function(int) fmtValue;
  final String Function(DateTime) fmtDay;

  const _MiniWeeklyChart({
    required this.data,
    required this.maxValue,
    required this.fmtValue,
    required this.fmtDay,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final h = c.maxHeight;
        // area teks dibuat sedikit lebih kecil + margin aman
        const valueTextH = 12.0;
        const labelTextH = 12.0;
        const gapTop = 2.0;
        const gapBottom = 4.0;
        const safety = 8.0; // buffer anti mepet

        final maxBarH = (h -
                valueTextH -
                gapTop -
                labelTextH -
                gapBottom -
                safety)
            .clamp(10.0, h);

        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children:
              data.map((e) {
                final pct = (maxValue == 0) ? 0.0 : e.total / maxValue;
                final barH = 8 + pct * (maxBarH - 8);
                final label = fmtDay(e.day);

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // nilai (kecil & ellipsis)
                      Text(
                        e.total == 0 ? '' : fmtValue(e.total),
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),
                        overflow: TextOverflow.ellipsis,
                        softWrap: false,
                      ),
                      const SizedBox(height: gapTop),
                      Container(
                        height: barH,
                        width: 12, // sedikit lebih ramping
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: gapBottom),
                      Text(label, style: const TextStyle(fontSize: 10)),
                    ],
                  ),
                );
              }).toList(),
        );
      },
    );
  }
}
