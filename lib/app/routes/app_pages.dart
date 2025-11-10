import 'package:app_digital_queue/app/modules/home/preview/splah_screen.dart';
import 'package:app_digital_queue/app/modules/home/services/authLogin.dart';
import 'package:app_digital_queue/app/modules/home/services/authRegister.dart';
import 'package:app_digital_queue/app/modules/home/views/main_view.dart';
import 'package:app_digital_queue/app/modules/home/views/reservation_view.dart';
import 'package:app_digital_queue/app/modules/home/views/saved_view.dart';
import 'package:app_digital_queue/app/modules/home/views/wishlist_view.dart';
import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(name: _Paths.SPLASH_SCREEN, page: () => const SplashScreen()),
    GetPage(name: _Paths.AUTHLOGIN, page: () => const Authlogin()),
    GetPage(name: _Paths.AUTHREGISTER, page: () => const Authregister()),
    GetPage(name: _Paths.MAIN, page: () => const MainView()),
    GetPage(name: _Paths.RESERVATION, page: () => const ReservationView()),
    GetPage(name: _Paths.WISHLIST, page: () => const WishlistView()),
    GetPage(name: _Paths.SAVED, page: () => const SavedView()),
  ];
}
