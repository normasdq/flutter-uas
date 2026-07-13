import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AppCameraController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  final profileImagePath = ''.obs;
  final reviewImagePath = ''.obs;
  final isLoading = false.obs;

  Future<String?> pickFromCamera() async {
    try {
      isLoading.value = true;
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (photo != null) {
        return photo.path;
      }
      return null;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengakses kamera: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> pickFromGallery() async {
    try {
      isLoading.value = true;
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );

      if (image != null) {
        return image.path;
      }
      return null;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengakses galeri: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> setProfileFromCamera() async {
    final path = await pickFromCamera();
    if (path != null) {
      profileImagePath.value = path;
    }
  }

  Future<void> setProfileFromGallery() async {
    final path = await pickFromGallery();
    if (path != null) {
      profileImagePath.value = path;
    }
  }

  Future<void> setReviewFromCamera() async {
    final path = await pickFromCamera();
    if (path != null) {
      reviewImagePath.value = path;
    }
  }

  Future<void> setReviewFromGallery() async {
    final path = await pickFromGallery();
    if (path != null) {
      reviewImagePath.value = path;
    }
  }

  bool get hasProfileImage => profileImagePath.value.isNotEmpty;

  bool get isProfileImageValid {
    if (profileImagePath.value.isEmpty) return false;
    return File(profileImagePath.value).existsSync();
  }
}
