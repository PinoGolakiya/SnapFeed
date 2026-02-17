import 'package:get/get.dart';
import '../screens/home_screen.dart';
import '../screens/fixed_feed_screen.dart';
import '../screens/dynamic_feed_screen.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: "/", page: () => const HomeScreen()),
    GetPage(name: "/fixed", page: () => const FixedFeedScreen()),
    GetPage(name: "/dynamic", page: () => const DynamicFeedScreen()),
  ];
}
