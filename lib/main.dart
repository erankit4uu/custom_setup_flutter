import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:localsphere/core/theme/app_theme.dart';
import 'package:localsphere/core/utils/responsive_helper.dart';
import 'package:localsphere/features/auth/presentation/bloc/auth_bloc.dart';
import 'core/di/injector_container.dart' as di;
import 'core/utils/app_route.dart';

void main() async {
  // 1. Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize Hive for Local Storage
  await Hive.initFlutter();
  await Hive.openBox('app_settings');
  await Hive.openBox('user_cache');

  // 3. Initialize Dependency Injection (GetIt)
  await di.init();

  // 4. Set up a BlocObserver for easier debugging (Optional)
  // Bloc.observer = AppBlocObserver();

  runApp(const LocalSphereApp());
}

class LocalSphereApp extends StatelessWidget {
  const LocalSphereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Providing AuthBloc at the top level so GoRouter can react to auth changes
        BlocProvider<AuthBloc>(
          create: (context) => di.sl<AuthBloc>()..add(AppStarted()),
        ),
      ],
      child: MaterialApp.router(
        title: 'LocalSphere',
        debugShowCheckedModeBanner: false,

        // Material 3 Theme Configuration
        theme: AppTheme.lightTheme,

        // Responsive Initialization
        builder: (context, child) {
          Responsive().init(context);
          return child!;
        },

        // GoRouter Configuration
        routerConfig: AppRouter.router,
      ),
    );
  }
}