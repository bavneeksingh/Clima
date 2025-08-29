import 'package:geolocator/geolocator.dart';

class Location {
  double? latitude;
  double? longitude;
  Future<void> getCurrentPosition() async {
    try {
      final LocationSettings locationSettings = LocationSettings(
        accuracy: LocationAccuracy.low,
      );
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: locationSettings,
      );
      print('Latitude :${position.latitude},Longitude :${position.longitude}');
      latitude = position.latitude;
      longitude = position.longitude;
    } catch (e) {
      print("Error Getting Location :$e");
    }
  }
}
