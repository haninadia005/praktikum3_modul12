import 'package:flutter_bloc/flutter_bloc.dart';

// Cubit ini sederhana, hanya mengelola angka integer (index halaman)
class PageCubit extends Cubit<int> {
  // Kondisi awal adalah 0 (Halaman Home)
  PageCubit() : super(0);

  // Fungsi untuk mengubah halaman
  void setPage(int newIndex) {
    emit(newIndex);
  }
}