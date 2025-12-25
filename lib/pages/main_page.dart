import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/page_cubit.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'settings_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar halaman yang akan ditampilkan sesuai urutan index
    final List<Widget> pages = [
      const HomePage(),
      const ProfilePage(),
      const SettingsPage(),
    ];

    return BlocBuilder<PageCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Tugas Praktikum 3"),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          // Body akan berubah sesuai index dari Cubit
          body: pages[currentIndex],

          // FITUR BOTTOM TAB BAR
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (value) {
              // Mengubah state index di Cubit
              context.read<PageCubit>().setPage(value);
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: "Settings",
              ),
            ],
          ),
        );
      },
    );
  }
}
