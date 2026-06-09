import 'package:geolocator/geolocator.dart';

class LocationService {
  // true = pakai lokasi fake
  // false = pakai GPS asli
  static const bool useFakeLocation = true;

  static Future<Position> getCurrentLocation() async {
    // =========================
    // FAKE LOCATION UNTUK DEMO
    // =========================
    if (useFakeLocation) {
      return Position(
        latitude: 3.5952,
        longitude: 98.6722,
        timestamp: DateTime.now(),
        accuracy: 1,
        altitude: 0,
        altitudeAccuracy: 1,
        heading: 0,
        headingAccuracy: 1,
        speed: 0,
        speedAccuracy: 1,
      );
    }

    // =========================
    // GPS ASLI
    // =========================

    bool serviceEnabled;
    LocationPermission permission;

    // cek GPS aktif atau tidak
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception('GPS tidak aktif');
    }

    // cek permission
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Permission lokasi ditolak');
    }

    // ambil lokasi sekarang
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
