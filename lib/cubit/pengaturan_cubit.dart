import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/pengaturan_helper.dart';

class PengaturanState {
  final String namaPelanggan;

  const PengaturanState({this.namaPelanggan = ''});

  PengaturanState copyWith({String? namaPelanggan}) {
    return PengaturanState(namaPelanggan: namaPelanggan ?? this.namaPelanggan);
  }
}

class PengaturanCubit extends Cubit<PengaturanState> {
  PengaturanCubit() : super(const PengaturanState());

  Future<void> muatPengaturan() async {
    final nama = await PengaturanHelper.ambilNama();

    emit(state.copyWith(namaPelanggan: nama));
  }

  Future<void> ubahNama(String nama) async {
    await PengaturanHelper.simpanNama(nama);

    emit(state.copyWith(namaPelanggan: nama));
  }
}
