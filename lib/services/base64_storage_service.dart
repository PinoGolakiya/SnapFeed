import 'package:get_storage/get_storage.dart';

class Base64StorageService {
  final box = GetStorage();
  final key = "images";

  List<String> loadImages() {
    return (box.read(key) ?? []).cast<String>();
  }

  void saveImages(List<String> list) {
    box.write(key, list);
  }
}
