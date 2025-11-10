import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cek apakah user sudah pernah login
  final prefs = await SharedPreferences.getInstance();
  final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Digital Queue",
      debugShowCheckedModeBanner: false,
      initialRoute: isLoggedIn
          ? Routes
                .MAIN // langsung ke home
          : Routes.SPLASH_SCREEN, // kalau belum login
      getPages: AppPages.routes,
    );
  }
}
