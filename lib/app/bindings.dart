import 'package:get/get.dart';
import '../controllers/image_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(ImageController());
  }
}
