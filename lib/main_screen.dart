import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_wealthapp/addentry.dart';
import 'package:my_wealthapp/dashboard.dart';
import 'history.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages =  [
    Dashboard(),
    History(),
    AddEntry(),
    AddEntry(),
    //ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: IndexedStack(
          index: _selectedIndex,
          children: _pages),


      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green.shade900,
        unselectedItemColor: Colors.brown,
        selectedLabelStyle: GoogleFonts.archivoBlack(fontSize: 10),
        unselectedLabelStyle: GoogleFonts.archivoBlack(fontSize: 10),

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "DASHBOARD",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "HISTORY"),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box),
            label: "ADD ENTRY",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "PROFILE"),
        ],
      ),

    );
  }
}
