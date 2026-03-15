import 'package:flutter/material.dart';
import 'package:scrapy/screens/home.dart';
import 'package:scrapy/screens/profile.dart';
import 'package:scrapy/screens/reels.dart';
import 'package:scrapy/screens/search.dart';
import 'package:scrapy/widgets/uihelper.dart';
import 'Message.dart';
class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}
class _BottomNavState extends State<BottomNav> {
 
  int _selectedIndex = 0;
  final List<Widget> _pages = [
 HomeScreen(),
 Reels(),
 Message(),
  Search(),
  Profile(),
  
  
];
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        
        backgroundColor: const Color(0xFF0b0e15),
      type: BottomNavigationBarType.fixed,
       selectedItemColor: Colors.white,
       
        items:  <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: UiHelper.CustomImage(imgurl:"Tab 1.png"),
            label: '',
          ),
          BottomNavigationBarItem(
  icon: ImageIcon(
    AssetImage("assets/image/reel.png"),
    color: Colors.white,
  ),
  label: '',
),
           BottomNavigationBarItem(
            icon: UiHelper.CustomImage(imgurl: "Messanger.png"),
              label: ''
          ),
          BottomNavigationBarItem(
            icon: UiHelper.CustomImage(imgurl: "Tab 2.png"),
            label: '',
          ),
          BottomNavigationBarItem(
  icon:  Image.asset(
    "assets/image/Oval (6).png",
  
    height: 30,
  ),
  label: '',
)
         
        ],
        currentIndex: _selectedIndex,
      
        onTap: _onItemTapped,
      ),
    );
  }
}