import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:majlis_app/features/auth/cubit/login_cubit.dart';
import 'package:majlis_app/features/auth/data/auth_repository.dart';
import 'package:majlis_app/features/auth/ui/login_screen.dart';
import 'package:majlis_app/core/theme/app_color.dart';
import 'package:majlis_app/features/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Cairo',
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: ColorScheme.dark(
          primary: AppColors.coral,
          onPrimary: AppColors.onCoral,
          surface: AppColors.surface,
          onSurface: AppColors.ink,
          error: AppColors.danger,
        ),
      ),

      builder: (context, child) {
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },
      routes: {'/login': (context) => const LoginScreen()},
      home: const SplashScreen()

      //  BlocProvider(
      //   create: (context) => LoginCubit(AuthRepository()),
      //   child: const LoginScreen(),
      // ),
    );
  }
}
