// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../cubit/keranjang_cubit.dart';
import '../helpers/hive_helper.dart';
import '../models/produk.dart';
import '../models/produk_favorit.dart';
import '../widgets/product_card.dart';
import '../widgets/theme_toggle_button.dart';

class HalamanProduk extends StatelessWidget {
  const HalamanProduk({super.key});

  static const daftarProduk = [
    Produk(id: 'p1', nama: 'Nasi Goreng', harga: 15000),
    Produk(id: 'p2', nama: 'Es Teh Manis', harga: 5000),
    Produk(id: 'p3', nama: 'Ayam Geprek', harga: 18000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk'),
        actions: const [ThemeToggleButton()],
      ),
      body: ListView.builder(
        itemCount: daftarProduk.length,
        itemBuilder: (context, index) {
          final produk = daftarProduk[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Column(
              children: [
                ProductCard(
                  produk: produk,
                  onTambah: () {
                    context.read<KeranjangCubit>().tambah(produk);
                  },
                ),
                ValueListenableBuilder<Box<ProdukFavorit>>(
                  valueListenable: HiveHelper.box.listenable(),
                  builder: (context, box, child) {
                    final favorit = box.containsKey(produk.id);

                    return Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () async {
                          if (favorit) {
                            await HiveHelper.hapusFavorit(produk.id);
                          } else {
                            await HiveHelper.tambahFavorit(
                              ProdukFavorit(
                                id: produk.id,
                                nama: produk.nama,
                                harga: produk.harga,
                              ),
                            );
                          }
                        },
                        icon: Icon(
                          favorit ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                        ),
                        label: Text(
                          favorit ? 'Hapus Favorit' : 'Tambah Favorit',
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
