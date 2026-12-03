import 'package:flutter/material.dart';
import 'package:majlis_app/core/theme/app_color.dart';

enum SnackType { success, error, info }

void showSnackBar(
  BuildContext context,
  String text, {
  SnackType type = SnackType.info,
}) {
  final (Color bg, IconData icon) = switch (type) {
    SnackType.success => (AppColors.live, Icons.check_circle_outline),
    SnackType.error => (AppColors.danger, Icons.error_outline),
    SnackType.info => (AppColors.surfaceRaised, Icons.info_outline),
  };

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: bg,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
}
