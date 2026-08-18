import 'package:electric_car/gen/assets.gen.dart';
import 'package:electric_car/navigation/navigation_item.dart';
import 'package:electric_car/widgets/battery_card.dart';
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
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: height * 0.42,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: height * 0.30,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: const [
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
                          "Good Morning,\nQazi Ammar",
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
                  label: "",
                  subtitle: "",
                  forwardArrow: Icons.arrow_forward_ios,
                  image: SizedBox.shrink(),
                  distance: "",
                  line: SizedBox.shrink(),
                  batteryLevel: "",
                  batteryKw: "",
                  batteryMode: "",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
