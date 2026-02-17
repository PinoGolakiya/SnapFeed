import 'dart:convert';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_feed/core/app_strings.dart';
import '../controllers/image_controller.dart';
import '../widgets/feed_shimmer_card.dart';

class DynamicFeedScreen extends GetView<ImageController> {
  const DynamicFeedScreen({super.key});

  Future<double> _ratio(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    final img = frame.image;
    return img.width / img.height;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  const Text(AppStrings.dynamicCard,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.base64Images.isEmpty) {
          return  const Center(child: Text(AppStrings.noImage));
        }

        return ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: controller.base64Images.length,
          itemBuilder: (_, i) {
            final bytes = base64Decode(controller.base64Images[i]);

            return FutureBuilder<double>(
              future: _ratio(bytes),
              builder: (_, snap) {
                if (!snap.hasData) {
                  return const FeedShimmerCard(
                    aspectRatio: 1.2, // visually balanced placeholder
                  );
                }

                return Card(
                  margin: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: AspectRatio(
                    aspectRatio: snap.data!,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.memory(
                        bytes,
                        fit: BoxFit.contain, // ✅ natural display
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      }),
    );
  }
}
