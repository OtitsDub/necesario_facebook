import 'package:facebook/pages/friends.dart';
import 'package:facebook/pages/marketplace.dart';
import 'package:facebook/pages/newsfeed.dart';
import 'package:facebook/pages/notifications.dart';
import 'package:facebook/pages/profile.dart';
import 'package:facebook/pages/reels.dart';
import 'package:flutter/material.dart';

class CostummainPage extends StatefulWidget {
  const CostummainPage({super.key});

  @override
  State<CostummainPage> createState() => _CostummainPageState();
}

class _CostummainPageState extends State<CostummainPage> {
  int currentPage = 0;

  List pages = [
    const Newsfeed(),
    const ReelsPage(),
    const FriendsPage (),
    const MarketplacePage(),
    const NotificationsPage(),
    const ProfilePage(),
    
  ];

  void onTapped(int index){
    setState(() {
      currentPage = index;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPage, 
        type: BottomNavigationBarType.fixed,
        onTap: onTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.ondemand_video), label: "Reels"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Friends"),
          BottomNavigationBarItem(icon: Icon(Icons.local_convenience_store), label: "Marketplace"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notifications"),
          BottomNavigationBarItem(icon: CircleAvatar(
            backgroundImage: AssetImage("assets/profile/prof4.jpg"),
          ), label: "Profile"),
        ]
      ),
    );
  }
}