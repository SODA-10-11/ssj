import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SODA', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue[800],
        iconTheme: const IconThemeData(color: Colors.white), // 햄버거 아이콘 흰색
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: .zero,
          children: [
            DrawerHeader(
              child: Text(
                'SODA',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              decoration: BoxDecoration(color: Colors.blue[800]),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('icon : favorite'),
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text('Copyright 2022 SODA  All rights reserved.'),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF4B6CB7),
        unselectedItemColor: Colors.grey,
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.error),
            label: 'Information',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_active_sharp),
            label: 'Notification',
          ),
        ],
      ),
    );
  }
}
