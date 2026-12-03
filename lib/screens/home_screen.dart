import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';

// The main screen: a dynamic app bar title and a bottom navigation bar
// with five items. The app bar title changes with the selected tab.

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Enhancement 2: one title per tab, same order as the pages below.
  static const List<String> _titles = <String>[
    appName,
    'Notifications',
    'Menu',
  ];

  static const List<Widget> _pages = <Widget>[
    NewsFeedScreen(),
    _PlaceholderPage(icon: Icons.ondemand_video, label: 'Videos'),
    NotificationScreen(),
    _PlaceholderPage(icon: Icons.menu, label: 'Menu'),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: TextStyle(
            color: AppColors.facebookBlue,
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        // Enhancement 3: more than 3 items needs the fixed type,
        // otherwise the bar switches to "shifting" and hides labels.
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.ondemand_video),
            label: 'Videos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.facebookBlue,
        unselectedItemColor: AppColors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

// Simple stand-in screen for tabs that don't have content yet.
class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 64.r, color: AppColors.grey),
          SizedBox(height: 8.h),
          Text(label, style: TextStyle(fontSize: 18.sp)),
        ],
      ),
    );
  }
}