import 'package:hive_flutter/hive_flutter.dart';

import '../models/produk_favorit.dart';

class HiveHelper {
  static const String boxName = 'produk_favorit';

  static Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ProdukFavoritAdapter());
    }

    await Hive.openBox<ProdukFavorit>(boxName);
  }

  static Box<ProdukFavorit> get box {
    return Hive.box<ProdukFavorit>(boxName);
  }

  static Future<void> tambahFavorit(ProdukFavorit produk) async {
    await box.put(produk.id, produk);
  }

  static Future<void> hapusFavorit(String id) async {
    await box.delete(id);
  }

  static bool isFavorit(String id) {
    return box.containsKey(id);
  }

  static List<ProdukFavorit> getSemuaFavorit() {
    return box.values.toList();
  }
}
