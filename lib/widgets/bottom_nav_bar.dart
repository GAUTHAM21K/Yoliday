import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../utils/app_theme.dart';
import '../utils/app_icons.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 375.w,
      height: 72.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
        boxShadow: AppColors.navShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, AppIcons.home, "Home"),
          _buildNavItem(1, AppIcons.portfolio, "Portfolio"),
          _buildNavItem(2, AppIcons.input, "Input"),
          _buildNavItem(3, AppIcons.profile, "Profile"),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String iconPath, String label) {
    final bool isSelected = currentIndex == index;
    final Color color = isSelected
        ? AppColors.activeOrange
        : AppColors.textSecondary;

    // Define sizes based on state
    final double iconSize = isSelected ? 24.sp : 20.sp;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 80.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              width: isSelected ? 30.w : 0, // Indicator expands from center
              height: 2.h,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.activeOrange : Colors.transparent,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(2.r),
                ),
              ),
            ),

            // This ensures the icon stays centered even when size changes
            SizedBox(
              height: 36.h, // Fixed height container to prevent layout shift
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.linear, // Slight bounce for a sleek feel
                  width: iconSize,
                  height: iconSize,
                  child: SvgPicture.asset(
                    iconPath,
                    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 2.h,
            ), // Tightened spacing for the smaller icon state
            // Label
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Roboto',
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                fontSize: 12.sp,
                color: color,
                height: 1.0,
              ),
              child: Text(label),
            ),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}
