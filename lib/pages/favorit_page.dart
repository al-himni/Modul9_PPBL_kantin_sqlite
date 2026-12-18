import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../helpers/hive_helper.dart';
import '../models/produk_favorit.dart';

class FavoritPage extends StatelessWidget {
  const FavoritPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produk Favorit')),
      body: ValueListenableBuilder<Box<ProdukFavorit>>(
        valueListenable: HiveHelper.box.listenable(),
        builder: (context, box, child) {
          final daftarFavorit = box.values.toList();

          if (daftarFavorit.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 70, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Belum ada produk favorit'),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: daftarFavorit.length,
            itemBuilder: (context, index) {
              final produk = daftarFavorit[index];

              return Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.fastfood)),
                  title: Text(produk.nama),
                  subtitle: Text('Rp${produk.harga}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () async {
                      await HiveHelper.hapusFavorit(produk.id);

                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Produk dihapus dari favorit'),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
