import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/page_cubit.dart';
import 'pages/main_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Inisialisasi Cubit di level paling atas
      create: (context) => PageCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Tugas Praktikum 3',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        // FITUR NAVIGATOR + NAMED ROUTES
        initialRoute: '/',
        routes: {
          '/': (context) => const MainPage(),
        },
      ),
    );
  }
}