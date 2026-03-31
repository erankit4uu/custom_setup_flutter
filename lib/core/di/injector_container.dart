import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! External
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // Features - Auth (Placeholder for next step)
  sl.registerFactory(() => AuthBloc());
  // sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  //! Core
  // sl.registerLazySingleton(() => NetworkInfo());
}