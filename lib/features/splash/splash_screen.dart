import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:majlis_app/core/theme/app_color.dart';
import 'package:majlis_app/core/utils/fade_rout.dart';
import 'package:majlis_app/features/auth/cubit/login_cubit.dart';
import 'package:majlis_app/features/auth/data/auth_repository.dart';
import 'package:majlis_app/features/auth/ui/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  @override
  void initState() {
    _goNext();
    super.initState();
    
  }

  Future<void> _goNext() async {

   

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

     final user = FirebaseAuth.instance.currentUser;

     if (user != null) {
       
     }

     Navigator.pushReplacement(
      context, 
      FadeRout(
         BlocProvider(
          create: (context) => LoginCubit(AuthRepository()),
          child: const LoginScreen(), 
          ) 
        )
      );
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
           Image.asset('assets/logo/logo_mono_black.png', height: 110,),
            const SizedBox(height: 20,),
            const Text(
              'اجتماعات مرئية بروح المجلس',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.inkMuted
              ),
            )
          ],
        ),
      ),
    );
  }
}