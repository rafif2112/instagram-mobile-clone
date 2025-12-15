import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class BottomNavigationItem extends StatelessWidget {
  const BottomNavigationItem({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade800, width: 1)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onItemSelected,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 28),
              activeIcon: Icon(Icons.home, size: 28),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.play_arrow, size: 20),
              ),
              activeIcon: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.white, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.play_arrow, size: 20, color: Colors.grey[900]),
              ),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Ionicons.paper_plane_outline, size: 26),
              activeIcon: Icon(Ionicons.paper_plane, size: 26),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.search, size: 28),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: CircleAvatar(
                radius: 14,
                backgroundImage: NetworkImage(
                  'https://avatars.githubusercontent.com/u/150683544?v=4',
                ),
              ),
                activeIcon: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 13,
                  backgroundImage: NetworkImage(
                  'https://avatars.githubusercontent.com/u/150683544?v=4',
                  ),
                ),
                ),
              label: '',
            ),
          ],
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          enableFeedback: false,
          type: BottomNavigationBarType.fixed,
        ),
      ),
    );
  }
}
