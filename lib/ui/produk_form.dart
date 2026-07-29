import 'package:flutter/material.dart';
import 'package:app_1/ui/produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({super.key});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final TextEditingController _kodeProdukTextBoxController =
      TextEditingController();
  final TextEditingController _namaProdukTextBoxController =
      TextEditingController();
  final TextEditingController _hargaProdukTextBoxController =
      TextEditingController();

  @override
  void dispose() {
    _kodeProdukTextBoxController.dispose();
    _namaProdukTextBoxController.dispose();
    _hargaProdukTextBoxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Produk"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _textboxKodeProduk(),
            const SizedBox(height: 16),
            _textboxNamaProduk(),
            const SizedBox(height: 16),
            _textboxHargaProduk(),
            const SizedBox(height: 20),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  Widget _textboxKodeProduk() {
    return TextField(
      controller: _kodeProdukTextBoxController,
      decoration: const InputDecoration(
        labelText: "Kode Produk",
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _textboxNamaProduk() {
    return TextField(
      controller: _namaProdukTextBoxController,
      decoration: const InputDecoration(
        labelText: "Nama Produk",
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _textboxHargaProduk() {
    return TextField(
      controller: _hargaProdukTextBoxController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: "Harga",
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        String kodeProduk = _kodeProdukTextBoxController.text;
        String namaProduk = _namaProdukTextBoxController.text;
        int harga = int.parse(_hargaProdukTextBoxController.text);
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>ProdukDetail(kodeProduk: kodeProduk, namaProduk: namaProduk, harga: harga,)));
      },
      child: const Text("Simpan"),
    );
  }
}