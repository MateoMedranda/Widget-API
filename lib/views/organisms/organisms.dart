import 'package:flutter/material.dart';
import '../atoms/atoms.dart';
import '../molecules/molecules.dart';
import '../../models/weather_model.dart';

class WeatherListOrganism extends StatelessWidget {
  final List<WeatherData> weatherList;
  final bool isLoading;
  final String error;
  final int currentPage;
  final int totalPages;
  final VoidCallback onPreviousPage;
  final VoidCallback onNextPage;
  final Function(int) onPageSelected;

  const WeatherListOrganism({
    required this.weatherList,
    required this.isLoading,
    required this.error,
    required this.currentPage,
    required this.totalPages,
    required this.onPreviousPage,
    required this.onNextPage,
    required this.onPageSelected,
    super.key,
  }) : super();

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error.isNotEmpty) {
      return Center(
        child: TextAtom(
          'Error: $error',
          style: const TextStyle(color: Colors.red),
        ),
      );
    }

    if (weatherList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconAtom(Icons.cloud_off, size: 48, color: Colors.grey),
            const SpacerAtom(height: 16),
            TextAtom(
              'No hay resultados',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: weatherList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: WeatherCardMolecule(
                  weather: weatherList[index],
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: TextAtom(
                          'Ubicación: ${weatherList[index].location} (${weatherList[index].latitude}, ${weatherList[index].longitude})',
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        PaginationMolecule(
          currentPage: currentPage,
          totalPages: totalPages,
          onPrevious: onPreviousPage,
          onNext: onNextPage,
          onPageSelected: onPageSelected,
        ),
      ],
    );
  }
}
