import 'package:flutter/material.dart';
import 'package:app_1/ui/produk_detail.dart';

class ProdukPage extends StatefulWidget {
  @override
  _ProdukPageState createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Produk"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: ListView(
        children: [
          // Produk 1
          Card(
            child: ListTile(
              leading: const Icon(Icons.laptop),
              title: const Text("Laptop"),
              subtitle: const Text("Rp8.000.000"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProdukDetail(
                      kodeProduk: "EL001",
                      namaProduk: "Laptop",
                      harga: 8000000,
                    ),
                  ),
                );
              },
            ),
          ),

          // Produk 2
          Card(
            child: ListTile(
              leading: const Icon(Icons.mouse),
              title: const Text("Mouse"),
              subtitle: const Text("Rp150.000"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProdukDetail(
                      kodeProduk: "EL002",
                      namaProduk: "Mouse",
                      harga: 150000,
                    ),
                  ),
                );
              },
            ),
          ),

          // Produk 3
          Card(
            child: ListTile(
              leading: const Icon(Icons.keyboard),
              title: const Text("Keyboard"),
              subtitle: const Text("Rp300.000"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProdukDetail(
                      kodeProduk: "EL003",
                      namaProduk: "Keyboard",
                      harga: 300000,
                    ),
                  ),
                );
              },
            ),
          ),

          // Produk 4
          Card(
            child: ListTile(
              leading: const Icon(Icons.monitor),
              title: const Text("Monitor"),
              subtitle: const Text("Rp2.000.000"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProdukDetail(
                      kodeProduk: "EL004",
                      namaProduk: "Monitor",
                      harga: 2000000,
                    ),
                  ),
                );
              },
            ),
          ),

          // Produk 5
          Card(
            child: ListTile(
              leading: const Icon(Icons.print),
              title: const Text("Printer"),
              subtitle: const Text("Rp2.500.000"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProdukDetail(
                      kodeProduk: "EL005",
                      namaProduk: "Printer",
                      harga: 2500000,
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