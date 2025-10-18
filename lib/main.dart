import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pet_finder_app/core/bloc/bloc_observer.dart';
import 'package:pet_finder_app/pet_finder_app.dart';
import 'core/di/dependency_injection.dart';

void main() async {
  Bloc.observer = MyBlocObserver();
  await ScreenUtil.ensureScreenSize();
  setupServiceLocator();
  runApp(const PetFinderApp());
}
