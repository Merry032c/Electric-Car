import 'dart:math' as math;

import 'package:electric_car/gen/assets.gen.dart';
import 'package:electric_car/navigation/custom_navigation_bar.dart';
import 'package:electric_car/navigation/navigation_item.dart';
import 'package:electric_car/widgets/battery_card.dart';
import 'package:electric_car/widgets/charging_station_card.dart';
import 'package:electric_car/widgets/distance_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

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
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9), // Light background for the body
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header + Car Stack Section
            SizedBox(
              height:
                  height *
                  0.42, // Ensures enough room for both header and overlapping car
              child: Stack(
                clipBehavior:
                    Clip.none, // Allows elements to render outside if needed
                children: [
                  // 1. Dark Header Background
                  Container(
                    height: height * 0.30,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF101720),
                          Color(0xFF1C242F),
                          Color(0xFF2C3847),
                        ],
                      ),
                    ),
                  ),

                  // 2. Greeting Text
                  const Positioned(
                    top: 60,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Good Morning,\nAli Raza",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                            height: 1.15,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "BMW X6 2018",
                          style: TextStyle(color: Colors.white54, fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  // 3. Notification Icon
                  Positioned(
                    top: 60,
                    right: 20,
                    child: Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),

                  // 4. Overlapping Car Image
                  Positioned(
                    bottom: 0,
                    right: -10, // Adjust to fit your image aspect ratio
                    child: Assets.images.car.image(
                      width: 320,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                BatteryCard(
                  label: "Battery",
                  subtitle: "Last charge 2w ago",
                  forwardArrow: Icons.arrow_forward_ios,
                  distance: "242 km",
                  line: Container(
                    width: 65,
                    height: 0.5,
                    decoration: BoxDecoration(color: Colors.grey),
                  ),
                  batteryLevel: "14%",
                  batteryKw: "120 kW",
                  image: Assets.icons.batteryIcon.svg(width: 60, height: 60),
                  batteryMode: "Saving Mode Battery",
                ),
                Column(
                  children: [
                    DistanceCard(
                      icon: Assets.icons.routeIcon.svg(height: 28),
                      lable: "1.345 km",
                      subtitle: "Total Distance",
                    ),
                    SizedBox(height: 15),
                    DistanceCard(
                      icon: Assets.icons.claude.svg(height: 28),
                      lable: "24° C",
                      subtitle: "Patchy Cloude",
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: ChargingStationCard(
                title: 'Find closest\ncharging stations',
                directionsButton: GetDirectionButton(label: "Get Directions"),
                routeButton: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF5FA0F9), Color(0xFF2F6FED)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withValues(alpha: 0.35),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Transform.rotate(
                    angle: math.pi / 4,
                    child: const Icon(
                      Icons.navigation,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
            // Rest of your dashboard cards will go here in the Column...
          ],
        ),
      ),
      bottomNavigationBar: CustomNavigationBar(
        currentIndex: _currentIndex,
        items: navigationItems,
        onItemSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

class GetDirectionButton extends StatelessWidget {
  final String label;
  const GetDirectionButton({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }
}
