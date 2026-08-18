import 'package:electric_car/gen/assets.gen.dart';
import 'package:electric_car/widgets/distance_card.dart';
import 'package:flutter/material.dart';

class BatteryCard extends StatelessWidget {
  final String label;
  final String subtitle;
  final IconData forwardArrow;
  final Widget image;
  final String distance;
  final Widget line;
  final String batteryLevel;
  final String batteryKw;
  final String batteryMode;
  const BatteryCard({
    super.key,
    required this.label,
    required this.subtitle,
    required this.forwardArrow,
    required this.image,
    required this.distance,
    required this.line,
    required this.batteryLevel,
    required this.batteryKw,
    required this.batteryMode,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 210,
            width: 160,
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            color: const Color.fromARGB(
                              255,
                              115,
                              115,
                              115,
                            ).withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    Icon(forwardArrow, color: Colors.black, size: 18),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    image,
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            distance,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 10),
                          line,
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                batteryLevel,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  batteryKw,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 7),
                Text(
                  batteryMode,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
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
