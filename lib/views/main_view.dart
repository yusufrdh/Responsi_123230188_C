import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controllers.dart';
import 'home_view.dart';
import 'profile_view.dart';

class MainView extends StatelessWidget {
  final MainController mainC = Get.put(MainController());

  final List<Widget> pages = [
    HomeView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: pages[mainC.currentIndex.value],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: mainC.currentIndex.value,
        onTap: mainC.changePage,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    ));
  }
}