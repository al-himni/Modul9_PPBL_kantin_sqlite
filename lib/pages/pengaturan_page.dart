import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/pengaturan_cubit.dart';
import '../cubit/theme_cubit.dart';

class PengaturanPage extends StatefulWidget {
  const PengaturanPage({super.key});

  @override
  State<PengaturanPage> createState() => _PengaturanPageState();
}

class _PengaturanPageState extends State<PengaturanPage> {
  final TextEditingController namaController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Profil Pelanggan',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          BlocBuilder<PengaturanCubit, PengaturanState>(
            builder: (context, state) {
              if (namaController.text != state.namaPelanggan) {
                namaController.text = state.namaPelanggan;
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: namaController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pelanggan',
                      hintText: 'Masukkan nama pelanggan',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final nama = namaController.text.trim();

                        if (nama.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Nama pelanggan tidak boleh kosong',
                              ),
                            ),
                          );
                          return;
                        }

                        await context.read<PengaturanCubit>().ubahNama(nama);

                        if (!context.mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Nama pelanggan berhasil disimpan'),
                          ),
                        );
                      },
                      child: const Text('Simpan Nama'),
                    ),
                  ),

                  if (state.namaPelanggan.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text('Nama pelanggan: ${state.namaPelanggan}'),
                    ),
                ],
              );
            },
          ),

          const Divider(height: 40),

          const Text(
            'Tampilan Aplikasi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              final isDarkMode = themeMode == ThemeMode.dark;

              return SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.dark_mode),
                title: const Text('Mode Gelap'),
                subtitle: Text(
                  isDarkMode ? 'Tema gelap aktif' : 'Tema terang aktif',
                ),
                value: isDarkMode,
                onChanged: (value) {
                  context.read<ThemeCubit>().ubahTema(value);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
