import 'package:flutter/material.dart';

class DistanceCard extends StatelessWidget {
  final Widget icon;
  final String lable;
  final String subtitle;
  const DistanceCard({
    super.key,
    required this.icon,
    required this.lable,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 160,
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              icon,
              Icon(Icons.arrow_forward_ios, color: Colors.black, size: 18),
            ],
          ),
          SizedBox(height: 10),
          Text(
            lable,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
