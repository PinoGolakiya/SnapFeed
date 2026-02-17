import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/image_controller.dart';
import '../core/app_strings.dart';
import '../widgets/feed_card.dart';

class FixedFeedScreen extends GetView<ImageController> {
  const FixedFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cardHeight = MediaQuery.of(context).size.height * 0.7;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.fixedCard,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.base64Images.isEmpty) {
          return const Center(child: Text(AppStrings.noImage));
        }

        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: controller.base64Images.length,
          itemBuilder: (_, i) => FeedCard(
            base64: controller.base64Images[i],
            fixedHeight: cardHeight,
          ),
        );
      }),
    );
  }
}
