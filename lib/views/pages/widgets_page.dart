import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/weather_controller.dart';
import '../atoms/atoms.dart';

class WidgetsPage extends StatefulWidget {
  const WidgetsPage({super.key});

  @override
  State<WidgetsPage> createState() => _WidgetsPageState();
}

class _WidgetsPageState extends State<WidgetsPage> {
  final List<Map<String, dynamic>> cities = [
    {'name': 'New York', 'size': 'x-large'},
    {'name': 'London', 'size': 'small'},
    {'name': 'Tokyo', 'size': 'medium'},
    {'name': 'Paris', 'size': 'large'},
    {'name': 'Sydney', 'size': 'small'},
    {'name': 'Madrid', 'size': 'x-large'},
    {'name': 'Berlin', 'size': 'medium'},
    {'name': 'Toronto', 'size': 'large'},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = context.read<WeatherController>();
      for (var cityData in cities) {
        controller.searchCity(cityData['name']);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextAtom(
          'Clima Global - Widgets',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[50]!, Colors.blue[100]!],
          ),
        ),
        child: Consumer<WeatherController>(
          builder: (context, controller, _) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: List.generate(cities.length, (index) {
                    final cityData = cities[index];
                    return CityWeatherWidget(
                      cityName: cityData['name'],
                      size: cityData['size'],
                    );
                  }),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CityWeatherWidget extends StatelessWidget {
  final String cityName;
  final String size;

  const CityWeatherWidget({
    required this.cityName,
    required this.size,
    super.key,
  });

  Map<String, dynamic> _getSizeConfig() {
    switch (size) {
      case 'x-large':
        return {
          'width': 240.0,
          'height': 240.0,
          'titleSize': 22.0,
          'tempSize': 56.0,
          'iconSize': 56.0,
        };
      case 'large':
        return {
          'width': 200.0,
          'height': 200.0,
          'titleSize': 18.0,
          'tempSize': 48.0,
          'iconSize': 48.0,
        };
      case 'medium':
        return {
          'width': 170.0,
          'height': 170.0,
          'titleSize': 15.0,
          'tempSize': 40.0,
          'iconSize': 40.0,
        };
      default:
        return {
          'width': 140.0,
          'height': 140.0,
          'titleSize': 12.0,
          'tempSize': 32.0,
          'iconSize': 32.0,
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final sizeConfig = _getSizeConfig();

    return Consumer<WeatherController>(
      builder: (context, controller, _) {
        final weather = controller.weather;
        final hasData = weather != null;

        final gradientColors = hasData
            ? weather.getTemperatureGradient()
            : [Colors.grey[400]!, Colors.grey[600]!];

        final shadowColor = gradientColors[0];

        return AnimatedScale(
          scale: 1.0,
          duration: const Duration(milliseconds: 300),
          child: GestureDetector(
            onTap: () {
              if (hasData) {
                controller.searchCity(cityName);
                _showWeatherModal(context);
              }
            },
            child: SizedBox(
              width: sizeConfig['width'],
              height: sizeConfig['height'],
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradientColors,
                  ),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: shadowColor.withValues(alpha: 0.5),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                padding: EdgeInsets.all(
                  size == 'x-large'
                      ? 20
                      : size == 'large'
                      ? 18
                      : size == 'medium'
                      ? 14
                      : 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextAtom(
                          cityName,
                          style: TextStyle(
                            fontSize: sizeConfig['titleSize'],
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        if (hasData)
                          TextAtom(
                            weather.getTemperatureLabel(),
                            style: TextStyle(
                              fontSize:
                                  (sizeConfig['titleSize'] as double) * 0.6,
                              color: Colors.white.withValues(alpha: 0.85),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                    if (hasData)
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconAtom(
                                  _getWeatherIcon(weather.weatherCode),
                                  size: sizeConfig['iconSize'],
                                  color: Colors.white,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    TextAtom(
                                      '${weather.temperature.toStringAsFixed(1)}°',
                                      style: TextStyle(
                                        fontSize: sizeConfig['tempSize'],
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    TextAtom(
                                      '${weather.windSpeed.toStringAsFixed(0)} km/h',
                                      style: TextStyle(
                                        fontSize:
                                            (sizeConfig['tempSize'] as double) *
                                            0.4,
                                        color: Colors.white.withValues(
                                          alpha: 0.8,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    else
                      Expanded(
                        child: Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ),
                      ),
                    if (hasData)
                      TextAtom(
                        'Presiona para más',
                        style: TextStyle(
                          fontSize: (sizeConfig['titleSize'] as double) * 0.55,
                          color: Colors.white.withValues(alpha: 0.7),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showWeatherModal(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          elevation: 24,
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(36),
          ),
          child: Consumer<WeatherController>(
            builder: (context, controller, _) {
              final weather = controller.weather;

              if (controller.isLoading) {
                return Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.grey[300]!, Colors.grey[500]!],
                    ),
                    borderRadius: BorderRadius.circular(36),
                  ),
                  child: const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                );
              }

              if (controller.error.isNotEmpty) {
                return Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.red[300]!, Colors.red[500]!],
                    ),
                    borderRadius: BorderRadius.circular(36),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red[300]!.withValues(alpha: 0.6),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                      const SizedBox(height: 16),
                      TextAtom(
                        'Error',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextAtom(
                        controller.error,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.red[700],
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const TextAtom(
                          'Cerrar',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                );
              }

              if (weather != null) {
                final gradientColors = weather.getTemperatureGradient();
                return Container(
                  padding: const EdgeInsets.all(28),
                  constraints: const BoxConstraints(maxWidth: 400),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: gradientColors,
                    ),
                    borderRadius: BorderRadius.circular(36),
                    boxShadow: [
                      BoxShadow(
                        color: gradientColors[0].withValues(alpha: 0.5),
                        blurRadius: 32,
                        offset: const Offset(0, 16),
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextAtom(
                                    weather.location,
                                    style: const TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  TextAtom(
                                    '${weather.latitude.toStringAsFixed(2)}°, ${weather.longitude.toStringAsFixed(2)}°',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white.withValues(
                                        alpha: 0.8,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconAtom(
                                _getWeatherIcon(weather.weatherCode),
                                size: 48,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              TextAtom(
                                weather.getTemperatureLabel(),
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              TextAtom(
                                'Categoría de temperatura',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.all(18),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextAtom(
                                    'Temperatura',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white.withValues(
                                        alpha: 0.8,
                                      ),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  TextAtom(
                                    '${weather.temperature.toStringAsFixed(1)}°C',
                                    style: const TextStyle(
                                      fontSize: 36,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  TextAtom(
                                    'Viento',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white.withValues(
                                        alpha: 0.8,
                                      ),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  TextAtom(
                                    weather.windSpeed.toStringAsFixed(1),
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  TextAtom(
                                    'km/h',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.white.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextAtom(
                                'Condición',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.7),
                                ),
                              ),
                              const SizedBox(height: 4),
                              TextAtom(
                                _getWeatherDescription(weather.weatherCode),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white.withValues(alpha: 0.95),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextAtom(
                          'Última actualización: ${weather.time}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.65),
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white.withValues(
                                alpha: 0.3,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const TextAtom(
                              'Cerrar',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Container(
                padding: const EdgeInsets.all(24),
                child: const TextAtom(
                  'Sin datos',
                  style: TextStyle(fontSize: 16),
                ),
              );
            },
          ),
        );
      },
    );
  }

  IconData _getWeatherIcon(String code) {
    final icons = {
      '0': Icons.sunny,
      '1': Icons.wb_sunny,
      '2': Icons.wb_cloudy,
      '3': Icons.cloud,
      '45': Icons.cloud,
      '48': Icons.cloud,
      '51': Icons.grain,
      '61': Icons.cloud_queue,
      '80': Icons.water_drop,
      '95': Icons.flash_on,
    };
    return icons[code] ?? Icons.help;
  }

  String _getWeatherDescription(String code) {
    final descriptions = {
      '0': 'Cielo despejado',
      '1': 'Principalmente despejado',
      '2': 'Parcialmente nublado',
      '3': 'Nublado',
      '45': 'Brumoso',
      '48': 'Escarcha',
      '51': 'Llovizna',
      '61': 'Lluvia',
      '80': 'Lluvia fuerte',
      '95': 'Tormenta',
    };
    return descriptions[code] ?? 'Desconocido';
  }
}
