import 'package:flutter/material.dart';
import 'package:majlis_app/core/theme/app_color.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.lable,
    required this.hint,
    this.controller,
    this.icon,
    this.isPassword = false,
    this.validator,
    this.onSubmitted,
  });

  final String lable;
  final String hint;
  final TextEditingController? controller;
  final IconData? icon;
  final bool isPassword;
  final String? Function(String?)? validator;
  final void Function(String)? onSubmitted;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool obscure = widget.isPassword;

  //  easy use Outline Input Border
  OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // lable
        Text(
          widget.lable,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.inkMuted,
          ),
        ),

        // custom text from field
        SizedBox(height: 6),

        TextFormField(
          controller: widget.controller,
          obscureText: obscure,
          validator: widget.validator,
          onFieldSubmitted: widget.onSubmitted,
          style: const TextStyle(fontSize: 16, color: AppColors.ink),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: TextStyle(color: AppColors.ink.withValues(alpha: 0.4)),
            prefixIcon: widget.icon != null
                ? Icon(widget.icon, color: AppColors.inkMuted)
                : null,
            suffixIcon: widget.isPassword
                ? IconButton(
                    tooltip: obscure ? "اظهار" : "اخفاء",
                    onPressed: () {},
                    icon: Icon(
                      obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.inkMuted,
                    ),
                  )
                : null,

            // border
            border: _border(AppColors.line),

            // enable Border
            enabledBorder: _border(AppColors.line),

            //focused Border
            focusedBorder: _border(AppColors.coral, 2),

            // error border
            errorBorder: _border(AppColors.danger),

            //focused error
            focusedErrorBorder: _border(AppColors.danger, 2),

            errorStyle: const TextStyle(
              fontSize: 13,
              color: Color(0xFFFF8A8F),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
