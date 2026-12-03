import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:majlis_app/core/theme/app_color.dart';
import 'package:majlis_app/core/widget/custom_button.dart';
import 'package:majlis_app/core/widget/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _fromKey = GlobalKey<FormState>();
  final _emailController  =  TextEditingController();
  final _passwordConttroller  = TextEditingController();

  @override
  void dispose(){
    _emailController.dispose();
    _passwordConttroller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, Constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 480,
                    minHeight: Constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 40),
                        Center(
                          child: Image.asset(
                            "assets/logo/logo_mono_black.png",
                            width: 200,
                            height: 72,
                          ),
                        ),
                        SizedBox(height: 40),

                        Text(
                          'اهلابك',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          " سجل دخولك بالايميل و كلمة المرور",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.inkMuted,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Custom text field (email)
                        CustomTextField(
                          lable: "البريد الاكتروني",
                          hint: "abod@gmail.com",
                          icon: Icons.mail_outline,
                          // controller: _emailController,
                          validator: (v) {
                            final value = v?.trim() ?? "";
                            if (value.isEmpty) return "اكتب بريدك الاكتروني";
                            if (!value.contains("@") || !value.contains(".")) {
                              return "البريد الاكتروني غير صحيح";
                            } else {
                              return null;
                            }
                          },
                        ),

                        // Custom text field (Password)
                        const SizedBox(height: 10),
                        CustomTextField(
                          lable: "كلمة المرور",
                          hint: "**********",
                          icon: Icons.lock_outline,
                          // controller: _passwordController,
                          isPassword: true,
                          validator: (v) {
                            if (v == null || v.isEmpty)
                              return "اكتب كلمة المرور";
                            if (v.length < 8)
                              return "كلمة المرور ٨ احرف على الاقل ";
                            return null;
                          },
                        ),
                        const SizedBox(height:50),
                        CustomButton(text: "تسجيل الدخول", onPressed: () {}),
                        const SizedBox(height: 16),
                        CustomButton(
                          text: "انشاء حساب جديد",
                          type: ButtonType.secondary,
                          onPressed: () {},
                        ),

                        const SizedBox(height: 40),

                        // divider
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: AppColors.ink.withValues(alpha: 0.4),
                              ),
                            ),
                            SizedBox(width: 3),
                            Text("او", style: TextStyle(color: AppColors.ink)),
                            SizedBox(width: 3),
                            Expanded(
                              child: Divider(
                                color: AppColors.ink.withValues(alpha: 0.4),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 32,),
                        // sign up with social

                        CustomButton(
                          text: "المتابعة بحساب Google",
                          type: ButtonType.secondary,
                           onPressed: (){}
                           )
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
