import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_feed/core/app_strings.dart';
import '../controllers/image_controller.dart';

class HomeScreen extends GetView<ImageController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.snapFeed,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              /// Status Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        AppStrings.storedImage,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        controller.base64Images.length.toString(),
                        style: const TextStyle(fontSize: 28),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// Select Button
              ElevatedButton.icon(
                icon: const Icon(Icons.photo_library),
                label: const Text(AppStrings.selectImage),
                onPressed: controller.uploading.value
                    ? null
                    : controller.pickMultipleImages,
              ),

              const SizedBox(height: 20),

              if (controller.uploading.value) ...[
                const LinearProgressIndicator(),
                const SizedBox(height: 8),
                const Text(AppStrings.uploading),
              ],

              const Spacer(),

              /// Feed Buttons
              ElevatedButton(
                onPressed: controller.base64Images.isEmpty
                    ? null
                    : () => Get.toNamed("/fixed"),
                child: const Text(AppStrings.openFixed),
              ),

              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: controller.base64Images.isEmpty
                    ? null
                    : () => Get.toNamed("/dynamic"),
                child: const Text(AppStrings.openDynamic),
              ),
            ],
          );
        }),
      ),
    );
  }
}
