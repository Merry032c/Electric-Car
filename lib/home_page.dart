import 'package:electric_car/gen/assets.gen.dart';
import 'package:electric_car/navigation/navigation_item.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final int _currentIndex = 0;

  final List<NavigationItem> navigationItems = [
    NavigationItem(
      icon: Assets.icons.car.svg(
        width: 25,
        height: 25,
        colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
      ),
      activeIcon: Assets.icons.car.svg(
        width: 25,
        height: 25,
        colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
      ),
    ),
    NavigationItem(
      icon: Assets.icons.light.svg(
        width: 25,
        height: 25,
        colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
      ),
      activeIcon: Assets.icons.light.svg(
        width: 25,
        height: 25,
        colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
      ),
    ),
    NavigationItem(
      icon: Icon(Icons.map, color: Colors.grey, size: 25),
      activeIcon: Icon(Icons.map, color: Colors.blue, size: 25),
    ),
    NavigationItem(
      icon: Assets.icons.hexagon.svg(
        width: 25,
        height: 25,
        colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
      ),
      activeIcon: Assets.icons.hexagon.svg(
        width: 25,
        height: 25,
        colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SingleChildScrollView(),
    );
  }
}
