import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    required this.currentIndex,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 6.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => onTap(0),
            tooltip: 'Calendar',
            color: currentIndex == 0 ? Theme.of(context).primaryColor : Colors.grey,
          ),
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () => onTap(1),
            tooltip: 'List',
            color: currentIndex == 1 ? Theme.of(context).primaryColor : Colors.grey,
          ),
          const SizedBox(width: 48), // Space for FAB
          IconButton(
            icon: const Icon(Icons.analytics),
            onPressed: () => onTap(2),
            tooltip: 'Stats',
            color: currentIndex == 2 ? Theme.of(context).primaryColor : Colors.grey,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => onTap(3),
            tooltip: 'Settings',
            color: currentIndex == 3 ? Theme.of(context).primaryColor : Colors.grey,
          ),
        ],
      ),
    );
  }
}