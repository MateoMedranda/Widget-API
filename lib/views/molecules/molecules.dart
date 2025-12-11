import 'package:flutter/material.dart';
import '../atoms/atoms.dart';
import '../../models/weather_model.dart';

// Tarjeta de clima
class WeatherCardMolecule extends StatelessWidget {
  final WeatherData weather;
  final VoidCallback? onTap;

  const WeatherCardMolecule({required this.weather, this.onTap, super.key})
    : super();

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

  @override
  Widget build(BuildContext context) {
    final gradientColors = weather.getTemperatureGradient();
    final shadowColor = gradientColors[0];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: shadowColor.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Encabezado con ícono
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
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      TextAtom(
                        '${weather.latitude.toStringAsFixed(2)}°, ${weather.longitude.toStringAsFixed(2)}°',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconAtom(
                        _getWeatherIcon(weather.weatherCode),
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextAtom(
                        weather.getTemperatureLabel(),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SpacerAtom(height: 24),

            // Temperatura principal
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextAtom(
                        'Temperatura',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SpacerAtom(height: 4),
                      TextAtom(
                        '${weather.temperature.toStringAsFixed(1)}°C',
                        style: const TextStyle(
                          fontSize: 32,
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
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SpacerAtom(height: 4),
                      TextAtom(
                        '${weather.windSpeed.toStringAsFixed(1)} km/h',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SpacerAtom(height: 16),

            // Descripción
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: TextAtom(
                _getWeatherDescription(weather.weatherCode),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.9),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SpacerAtom(height: 12),

            // Hora
            TextAtom(
              'Última actualización: ${weather.time}',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Barra de búsqueda con botón
class SearchBarMolecule extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;
  final VoidCallback onClear;

  const SearchBarMolecule({
    required this.controller,
    required this.onSearch,
    required this.onClear,
    super.key,
  }) : super();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SearchFieldAtom(
            controller: controller,
            hintText: 'Buscar ciudad...',
            onChanged: (_) {},
            onSubmitted: () => onSearch(),
          ),
        ),
        const SizedBox(width: 8),
        ButtonAtom(
          label: 'Buscar',
          onPressed: onSearch,
          backgroundColor: Colors.blue,
        ),
        const SizedBox(width: 8),
        ButtonAtom(
          label: 'Limpiar',
          onPressed: onClear,
          backgroundColor: Colors.grey,
        ),
      ],
    );
  }
}

// Indicador de paginación
class PaginationMolecule extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final Function(int) onPageSelected;

  const PaginationMolecule({
    required this.currentPage,
    required this.totalPages,
    required this.onPrevious,
    required this.onNext,
    required this.onPageSelected,
    super.key,
  }) : super();

  @override
  Widget build(BuildContext context) {
    if (totalPages <= 1) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ButtonAtom(
            label: '← Anterior',
            onPressed: onPrevious,
            backgroundColor: currentPage > 0 ? Colors.blue : Colors.grey,
          ),
          const SizedBox(width: 16),
          ...List.generate(totalPages, (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () => onPageSelected(index),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? Colors.blue
                        : Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                  child: TextAtom(
                    '${index + 1}',
                    style: TextStyle(
                      color: currentPage == index ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(width: 16),
          ButtonAtom(
            label: 'Siguiente →',
            onPressed: onNext,
            backgroundColor: currentPage < totalPages - 1
                ? Colors.blue
                : Colors.grey,
          ),
        ],
      ),
    );
  }
}
