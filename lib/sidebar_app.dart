import 'package:flutter/material.dart';
import 'package:flutter_application_kasir/page/history_page.dart'
    show HistoryPage;
import 'package:flutter_application_kasir/page/home_page.dart';
import 'package:flutter_application_kasir/page/manajemen_produk_page.dart';
import 'package:flutter_application_kasir/page/transaksi_penjualan.dart';

class SidebarApp extends StatefulWidget {
  const SidebarApp({super.key});

  @override
  State<SidebarApp> createState() => _SidebarAppState();
}

class _SidebarAppState extends State<SidebarApp> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue.shade300),
            child: const Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            title: Container(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                children: [
                  Icon(Icons.home_outlined, color: Colors.blue.shade600),
                  const SizedBox(width: 10),
                  const Text('Home'),
                ],
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HomePage()),
              );
            },
          ),
          ListTile(
            title: Container(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                children: [
                  Icon(Icons.inventory_sharp, color: Colors.blue.shade600),
                  const SizedBox(width: 10),
                  const Text('Manajemen Produk'),
                ],
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ManajemenProdukPage()),
              );
            },
          ),

          ListTile(
            title: Container(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                children: [
                  Icon(Icons.account_balance, color: Colors.blue.shade600),
                  const SizedBox(width: 10),
                  const Text('Transaksi Penjualan'),
                ],
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TransaksiPenjualan()),
              );
            },
          ),
          ListTile(
            title: Container(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                children: [
                  Icon(Icons.history, color: Colors.blue.shade600),
                  const SizedBox(width: 10),
                  const Text('History Penjualan'),
                ],
              ),
            ),
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const HistoryPage()));
            },
          ),
        ],
      ),
    );
  }
}
