import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:pet_finder_app/features/onboarding/presentation/screens/widgets/onboarding_description.dart';
import 'package:pet_finder_app/features/onboarding/presentation/screens/widgets/onboarding_title.dart';

class OnboardingContent extends StatelessWidget {
  const OnboardingContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OnboardingTitle(title: 'Find Your Best\nCompanion With Us'),
        Gap(10.h),
        OnboardingDescription(
          description:
              'Join & discover the best suitable pets as\nper your preferences in your location',
        ),
      ],
    );
  }
}
