import 'package:flutter/material.dart';
import 'view/pages/tic_tac_toe_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe Futurista',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E27),
      ),
      home: const TicTacToeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}