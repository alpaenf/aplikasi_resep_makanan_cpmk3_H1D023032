import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/theme/app_theme.dart';
import 'app/routes/app_pages.dart';

void main() {
  // Disable GetX logs and warnings in release mode
  Get.isLogEnable = false;
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Resepin - Aplikasi Resep Makanan',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),
      // Nonaktifkan GetX default logger untuk menghilangkan warning
      enableLog: false,
      // Gunakan font sistem, bukan GetX default font
      smartManagement: SmartManagement.full,
    );
  }
}
