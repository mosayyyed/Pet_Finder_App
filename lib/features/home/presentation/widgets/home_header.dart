import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pet_finder_app/core/theming/app_assets.dart';

import '../../../../core/theming/styles.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Find Your Forever Pet', style: TextStyles.font24BlackBold),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              AppAssets.notificationIcon,
              width: 24.w,
              height: 24.h,
            ),
          ),
        ],
      ),
    );
  }
}
