import 'dart:convert';
import 'package:clima/screens/location.dart';
import 'package:http/http.dart' as http;

Location ls = new Location();

class NetworkHelper {
  Future<dynamic> Getcitylocation(String Cityname) async {
    final Uri url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather'
      '?q=$Cityname&appid=7b3c7d1b3dc86ecfab2312c9e55c4af6&units=metric',
    );
    http.Response response = await http.get(url);
    if (response.statusCode == 200) {
      String Data1 = response.body;
      return jsonDecode(response.body);
    } else {
      print("Error ${response.statusCode}");
    }
  }

  Future<dynamic> getData() async {
    double? lat = ls.latitude;
    double? long = ls.longitude;
    final Uri url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$long&appid=7b3c7d1b3dc86ecfab2312c9e55c4af6&units=metric',
    );
    http.Response response = await http.get(url);
    if (response.statusCode == 200) {
      String Data = response.body;
      // ❌ Mistake: you only printed the response, but never returned it
      // So getData() always ends up returning null
      // return Data;  (would return raw string)
      // ✅ Correct way:
      return jsonDecode(response.body);
    } else {
      print("Error ${response.statusCode}");
      // ✅ Must also return something here, otherwise function may return null
    }
  }
}
