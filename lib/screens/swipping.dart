import 'package:flutter/material.dart';
import 'package:to_dolist_app/screens/home.dart';
import 'package:to_dolist_app/screens/profile.dart';
class SwipWithPages extends StatefulWidget {
   final int userId;
  const SwipWithPages({super.key, required this.userId});

  @override
  State<SwipWithPages> createState() => _HomeWithPagesState();
}

class _HomeWithPagesState extends State<SwipWithPages> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: [
  HomePage(userId: widget.userId),
  ProfilePage(userId: widget.userId),
],

           ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
            _pageController.animateToPage(
              index,
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
