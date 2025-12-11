import 'package:flutter/material.dart';

class WeatherData {
  final String location;
  final double latitude;
  final double longitude;
  final double temperature;
  final String weatherCode;
  final double windSpeed;
  final String time;

  WeatherData({
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.weatherCode,
    required this.windSpeed,
    required this.time,
  });

  // Determinar color según temperatura
  List<Color> getTemperatureGradient() {
    if (temperature < 10) {
      // Frío - Azul 
      return [Colors.blue[400]!, Colors.blue[700]!];
    } else if (temperature < 20) {
      // Templado - Verde
      return [Colors.green[400]!, Colors.green[700]!];
    } else {
      // Cálido - Amarillo/Naranja
      return [Colors.amber[400]!, Colors.orange[700]!];
    }
  }

  String getTemperatureLabel() {
    if (temperature < 10) {
      return '❄️ Frío';
    } else if (temperature < 20) {
      return '🌿 Templado';
    } else {
      return '🔥 Cálido';
    }
  }
}
