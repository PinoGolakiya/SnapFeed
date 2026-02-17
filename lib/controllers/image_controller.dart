import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../services/base64_storage_service.dart';

class ImageController extends GetxController {
  final picker = ImagePicker();
  final storage = Base64StorageService();

  RxList<String> base64Images = <String>[].obs;
  RxBool uploading = false.obs;

  @override
  void onInit() {
    base64Images.value = storage.loadImages();
    super.onInit();
  }

  Future<void> pickMultipleImages() async {
    final files = await picker.pickMultiImage(imageQuality: 100);
    if (files.isEmpty) return;

    uploading.value = true;

    for (var file in files) {
      await uploadOneByOne(file);
    }

    uploading.value = false;
    storage.saveImages(base64Images);
  }

  Future<void> uploadOneByOne(XFile file) async {
    final bytes = await File(file.path).readAsBytes();
    final base64Str = base64Encode(bytes);

    await Future.delayed(const Duration(milliseconds: 500)); // simulate upload

    base64Images.add(base64Str);
  }
}
