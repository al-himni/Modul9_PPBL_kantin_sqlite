// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/pengaturan_helper.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light);

  Future<void> loadTheme() async {
    final isDarkMode = await PengaturanHelper.ambilTema();

    emit(isDarkMode ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> toggle() async {
    final newTheme = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

    await PengaturanHelper.simpanTema(newTheme == ThemeMode.dark);

    emit(newTheme);
  }

  Future<void> ubahTema(bool isDarkMode) async {
    await PengaturanHelper.simpanTema(isDarkMode);

    emit(isDarkMode ? ThemeMode.dark : ThemeMode.light);
  }
}
