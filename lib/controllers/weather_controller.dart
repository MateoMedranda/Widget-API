import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherController with ChangeNotifier {
  final WeatherService _service = WeatherService();

  WeatherData? _weather;
  final Map<String, WeatherData> _weatherCache = {};
  List<String> _suggestedCities = [];
  bool _isLoading = false;
  String _error = '';
  String _currentCity = '';

  WeatherData? get weather => _weather;
  List<String> get suggestedCities => _suggestedCities;
  bool get isLoading => _isLoading;
  String get error => _error;
  String get currentCity => _currentCity;

  // Obtener datos cacheados de una ciudad específica
  WeatherData? getCityWeather(String cityName) {
    return _weatherCache[cityName];
  }

  // Buscar ciudad
  Future<void> searchCity(String cityName) async {
    if (cityName.isEmpty) {
      _weather = null;
      _error = '';
      _suggestedCities = [];
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _weather = await _service.searchCity(cityName);
      _weatherCache[cityName] = _weather!;
      _currentCity = cityName;
      _suggestedCities = [];
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      _weather = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Obtener sugerencias
  Future<void> getSuggestions(String query) async {
    if (query.isEmpty) {
      _suggestedCities = [];
      notifyListeners();
      return;
    }

    try {
      _suggestedCities = await _service.getSuggestions(query);
      notifyListeners();
    } catch (e) {
      _suggestedCities = [];
      notifyListeners();
    }
  }

  // Limpiar estado
  void clear() {
    _weather = null;
    _error = '';
    _suggestedCities = [];
    _currentCity = '';
    notifyListeners();
  }
}
