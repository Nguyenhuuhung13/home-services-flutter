import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../map/map_screen.dart';
import '../activity/activity_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  // Danh sách các màn hình
  final List<Widget> _screens = [
    const HomeScreen(),     // Tab 0: Trang chủ
    const MapScreen(),      // Tab 1: Bản đồ
    const ActivityScreen(), // Tab 2: Hoạt động
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFF0D47A1), // Màu xanh chủ đạo
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Trang chủ"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Bản đồ"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Hoạt động"),
        ],
      ),
    );
  }
}