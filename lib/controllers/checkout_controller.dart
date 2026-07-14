import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class CheckoutController extends GetxController {
  final selectedPayment = 'Transfer Bank'.obs;
  
  // Default location: Monas, Jakarta
  final deliveryLocation = const LatLng(-6.1754, 106.8272).obs;
  final isLoadingLocation = true.obs;

  @override
  void onInit() {
    super.onInit();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    try {
      isLoadingLocation.value = true;
      
      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar('Informasi', 'Layanan lokasi dinonaktifkan, menggunakan lokasi default.');
        return;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar('Informasi', 'Izin lokasi ditolak, menggunakan lokasi default.');
          return;
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        Get.snackbar('Informasi', 'Izin lokasi ditolak permanen, menggunakan lokasi default.');
        return;
      } 

      // Permissions are granted, get current position
      final position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      deliveryLocation.value = LatLng(position.latitude, position.longitude);
      
    } catch (e) {
      Get.snackbar('Error', 'Gagal mendapatkan lokasi: $e');
    } finally {
      isLoadingLocation.value = false;
    }
  }
}
