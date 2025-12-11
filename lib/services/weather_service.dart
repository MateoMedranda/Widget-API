import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather_model.dart';

class WeatherService {
  final String forecastUrl = 'https://api.open-meteo.com/v1/forecast';
  final String geocodingUrl = 'https://geocoding-api.open-meteo.com/v1/search';

  // Paso 1: Obtener coordenadas del nombre de la ciudad
  Future<Map<String, dynamic>> getCoordinates(String cityName) async {
    try {
      final url = '$geocodingUrl?name=$cityName&count=1&language=es';

      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final results = json['results'] as List?;

        if (results == null || results.isEmpty) {
          throw Exception('Ciudad no encontrada: $cityName');
        }

        return results[0];
      } else {
        throw Exception('Error en geocodificación: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Paso 2: Obtener clima con coordenadas
  Future<WeatherData> getWeatherByCoordinates({
    required double latitude,
    required double longitude,
    required String cityName,
  }) async {
    try {
      final url =
          '$forecastUrl?latitude=$latitude&longitude=$longitude&current=temperature_2m,weather_code,wind_speed_10m';

      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        final weather = WeatherData(
          location: cityName,
          latitude: latitude,
          longitude: longitude,
          temperature: (json['current']['temperature_2m'] ?? 0.0).toDouble(),
          weatherCode: (json['current']['weather_code'] ?? 0).toString(),
          windSpeed: (json['current']['wind_speed_10m'] ?? 0.0).toDouble(),
          time: json['current']['time'] ?? '',
        );

        return weather;
      } else {
        throw Exception('Error en API de clima: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Combina ambas en una sola función
  Future<WeatherData> searchCity(String cityName) async {
    // Paso 1: Obtener coordenadas
    final coords = await getCoordinates(cityName);
    final latitude = coords['latitude'] as double;
    final longitude = coords['longitude'] as double;
    final name = coords['name'] as String;

    // Paso 2: Obtener clima
    return getWeatherByCoordinates(
      latitude: latitude,
      longitude: longitude,
      cityName: name,
    );
  } 

  // Obtener sugerencias de ciudades
  Future<List<String>> getSuggestions(String query) async {
    if (query.isEmpty) return [];

    try {
      final url = '$geocodingUrl?name=$query&count=10&language=es';

      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final results = json['results'] as List?;

        if (results == null || results.isEmpty) {
          return [];
        }

        return results.map((city) => city['name'] as String).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}
