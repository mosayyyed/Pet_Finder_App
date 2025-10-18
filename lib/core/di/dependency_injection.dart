import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../../features/home/data/apis/home_api_service.dart';
import '../../features/home/data/repos/home_repo_impl.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../networking/dio_factory.dart';

final getIt = GetIt.instance;

setupServiceLocator() {
  _setupHome();
}

_setupHome() {
  getIt.registerLazySingleton<Dio>(() => DioFactory.create());

  getIt.registerLazySingleton<HomeApiService>(() => HomeApiService(getIt()));

  getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(getIt()));

  getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt()));
}
