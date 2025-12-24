import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'maintenance_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    const HomeScreen(),
    const MaintenanceScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "اكتشف"),
          BottomNavigationBarItem(icon: Icon(Icons.build), label: "صيانة"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "ملفي"),
        ],
      ),
    );
  }
}
