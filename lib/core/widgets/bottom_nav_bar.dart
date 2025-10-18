import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pet_finder_app/core/theming/app_assets.dart';
import '../theming/colors.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 70.h,
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: onTap,
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.white,
            selectedItemColor: AppColors.mainTeal,
            unselectedItemColor: AppColors.gray,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            elevation: 0,
            iconSize: 28.sp,
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(AppAssets.homeIcon),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(AppAssets.heartIcon),
                label: 'Favorites',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(AppAssets.messagesIcon),
                label: 'Messages',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(AppAssets.profileIcon),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
