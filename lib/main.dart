import 'package:flutter/material.dart';

import 'addentry.dart';
import 'create_account.dart';
import 'dashboard.dart';
import 'history.dart';
import 'login_myapp.dart';
import 'package:google_fonts/google_fonts.dart';
import 'main_screen.dart';
import 'profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        //appBarTheme: AppBarTheme(backgroundColor: Colors.brown,),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
      ),
      home: const MainScreen(),
    );
  }
}


