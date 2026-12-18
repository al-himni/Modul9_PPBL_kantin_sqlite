import 'package:hive/hive.dart';

part 'produk_favorit.g.dart';

@HiveType(typeId: 0)
class ProdukFavorit {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String nama;

  @HiveField(2)
  final int harga;

  ProdukFavorit({required this.id, required this.nama, required this.harga});
}
