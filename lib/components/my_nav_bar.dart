import 'package:flutter/material.dart';
import 'package:real_estate_app/constants/color.dart';

class MyNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const MyNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4),
      height: 70,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Nav items row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(icon: Icons.home, label: "Home", index: 0),
              _buildNavItem(
                icon: Icons.contact_mail_rounded,
                label: "Lists",
                index: 1,
              ),
              const SizedBox(width: 60), // space for center button
              _buildNavItem(icon: Icons.more_outlined, label: "More", index: 3),
              _buildNavItem(icon: Icons.person, label: "Profile", index: 4),
            ],
          ),

          // Center Add Button (now a nav item too)
          Positioned(
            child: GestureDetector(
              onTap: () => onTap(2), // now it's index 2
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: currentIndex == 2 ? MyColor.cyberGreen : Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.add,
                  size: 32,
                  color: currentIndex == 2 ? Colors.white : Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isActive = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      child: SizedBox(
        width: 60,
        child: Center(
          child: isActive
              ? Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 2),
                      child: Icon(
                        Icons.circle,
                        size: 8,
                        color: MyColor.cyberGreen,
                      ),
                    ),
                    Text(
                      label,
                      style: const TextStyle(
                        color: MyColor.cyberGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                )
              : Icon(icon, color: Colors.grey),
        ),
      ),
    );
  }
}
