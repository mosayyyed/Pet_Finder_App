import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:pet_finder_app/core/routing/app_router.dart';
import 'package:pet_finder_app/core/theming/colors.dart';
import 'package:pet_finder_app/features/onboarding/presentation/screens/widgets/get_started_button.dart';
import 'package:pet_finder_app/features/onboarding/presentation/screens/widgets/onboarding_content.dart';
import 'package:pet_finder_app/features/onboarding/presentation/screens/widgets/pet_image.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _handleGetStarted(BuildContext context) {
    // Replace stack with home route to prevent returning to onboarding
    context.go(AppRouter.kHomeScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              Gap(64.h),
              const PetImageWidget(),
              Gap(69.h),
              const OnboardingContent(),
              Gap(61.h),
              GetStartedButton(onPressed: () => _handleGetStarted(context)),
            ],
          ),
        ),
      ),
    );
  }
}
