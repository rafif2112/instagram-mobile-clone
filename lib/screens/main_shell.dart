import 'package:flutter/material.dart';
import 'package:clone_instagram/screens/home.dart';
import 'package:clone_instagram/screens/search.dart';
import 'package:clone_instagram/screens/reels.dart';
import 'package:clone_instagram/screens/messages/message.dart';
import 'package:clone_instagram/screens/profile.dart';
import 'package:clone_instagram/widgets/bottom_navigation.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  static const List<Widget> _pages = [
    HomeScreen(),
    ReelsScreen(),
    MessageScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  void _handleTap(int index) {
    if (index == _currentIndex) {
      return;
    }

    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        physics: const PageScrollPhysics(),
        onPageChanged: (index) => setState(() => _currentIndex = index),
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationItem(
        currentIndex: _currentIndex,
        onItemSelected: _handleTap,
      ),
    );
  }
}
