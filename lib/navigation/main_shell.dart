import 'package:flutter/material.dart';
import 'package:clone_instagram/features/home/screens/home_screen.dart';
import 'package:clone_instagram/features/search/screens/search_screen.dart';
import 'package:clone_instagram/features/reels/screens/reels_screen.dart';
import 'package:clone_instagram/features/messages/screens/message_screen.dart';
import 'package:clone_instagram/features/profile/screens/profile_screen.dart';
import 'package:clone_instagram/shared/widgets/bottom_navigation.dart';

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
