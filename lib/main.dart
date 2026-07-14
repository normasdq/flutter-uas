import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'theme/app_theme.dart';
import 'controllers/product_controller.dart';
import 'controllers/cart_controller.dart';
import 'controllers/camera_controller.dart';
import 'controllers/wishlist_controller.dart';
import 'screens/splash_screen.dart';
import 'controllers/checkout_controller.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/search_screen.dart';
import 'screens/login_screen.dart';
import 'screens/wishlist_screen.dart';
import 'screens/checkout_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'GadgetZone - Toko Gadget',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,

      initialBinding: BindingsBuilder(() {
        Get.put(ProductController());
        Get.put(CartController());
        Get.put(AppCameraController());
        Get.put(WishlistController());
        Get.put(CheckoutController());
      }),

      initialRoute: '/splash',

      getPages: [
        GetPage(name: '/splash', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/home', page: () => HomeScreen()),
        GetPage(
          name: '/product-detail',
          page: () => const ProductDetailScreen(),
        ),
        GetPage(name: '/search', page: () => const SearchScreen()),
        GetPage(name: '/wishlist', page: () => const WishlistScreen()),
        GetPage(name: '/checkout', page: () => CheckoutScreen()),
      ],
    );
  }
}
