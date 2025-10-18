import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pet_finder_app/core/di/dependency_injection.dart';
import 'package:pet_finder_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:pet_finder_app/features/home/presentation/screens/home_screen.dart';
import 'package:pet_finder_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:pet_finder_app/features/splash/presentation/screens/splash_screen.dart';

class AppRouter {
  static const String kSplashScreen = '/';
  static const String kOnboardingScreen = '/onboarding_screen';
  static const String kHomeScreen = '/home_screen';
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: kSplashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: kOnboardingScreen,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: kHomeScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<HomeCubit>()..getBreeds(),
          child: const HomeScreen(),
        ),
      ),
    ],
  );
}
