import 'package:shared_preferences/shared_preferences.dart';

class PengaturanHelper {
  static const String keyTema = 'tema_aplikasi';
  static const String keyNama = 'nama_pelanggan';

  // Menyimpan preferensi tema
  static Future<void> simpanTema(bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyTema, isDarkMode);
  }

  // Mengambil preferensi tema
  static Future<bool> ambilTema() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyTema) ?? false;
  }

  // Menyimpan nama pelanggan
  static Future<void> simpanNama(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyNama, nama);
  }

  // Mengambil nama pelanggan
  static Future<String> ambilNama() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyNama) ?? '';
  }
}