import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/weather_controller.dart';
import '../atoms/atoms.dart';
import '../molecules/molecules.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  late TextEditingController _searchController;

  @override
  void initState() { 
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Validar que solo contenga letras y espacios
  String _filterText(String text) {
    return text.replaceAll(RegExp(r'[0-9]'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextAtom(
          'Clima Global',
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
        // PROVIDER: Consumer<WeatherController> escucha cambios del controlador.
        // Cada vez que notifyListeners() se llama, este builder se ejecuta nuevamente
        // con el estado actualizado del controlador.
        child: Consumer<WeatherController>(
          builder: (context, controller, _) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        final filtered = _filterText(value);
                        if (filtered != value) {
                          _searchController.value = TextEditingValue(
                            text: filtered,
                            selection: TextSelection.collapsed(
                              offset: filtered.length,
                            ),
                          );
                        }
                        // PROVIDER
                        controller.getSuggestions(filtered);
                      },
                      onSubmitted: (value) {
                        final filtered = _filterText(value);
                        _searchController.text = filtered;
                        // PROVIDER
                        controller.searchCity(filtered);
                      },
                      decoration: InputDecoration(
                        hintText: 'Buscar ciudad...',
                        hintStyle: TextStyle(color: Colors.grey[400]),
                        prefixIcon: const Icon(
                          Icons.location_on,
                          color: Colors.blue,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  _searchController.clear();
                                  // PROVIDER
                                  controller.clear();
                                },
                              )
                            : null,
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SpacerAtom(height: 20),

                  // PROVIDER: controller.isLoading es actualizado por notifyListeners()
                  // Resultado - Renderiza diferentes UI según el estado del controlador
                  Expanded(
                    child: controller.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.blue,
                              ),
                            ),
                          )
                        // PROVIDER
                        : controller.error.isNotEmpty
                        ? Center(
                            child: Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.red[50],
                                border: Border.all(color: Colors.red[200]!),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    size: 48,
                                    color: Colors.red[400],
                                  ),
                                  const SpacerAtom(height: 12),
                                  TextAtom(
                                    'Error',
                                    style: TextStyle(
                                      color: Colors.red[700],
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SpacerAtom(height: 8),
                                  TextAtom(
                                    controller.error,
                                    style: TextStyle(
                                      color: Colors.red[600],
                                      fontSize: 14,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )
                        // PROVIDER muestra datos actualizado por notifyListeners
                        : controller.weather != null
                        ? SingleChildScrollView(
                            child: WeatherCardMolecule(
                              weather: controller.weather!,
                            ),
                          )
                        // PROVIDER  estado inicial, sin busqueda aun
                        : Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.cloud_circle,
                                  size: 64,
                                  color: Colors.blue[300],
                                ),
                                const SpacerAtom(height: 16),
                                TextAtom(
                                  'Busca una ciudad',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SpacerAtom(height: 8),
                                TextAtom(
                                  'Escribe el nombre de cualquier ciudad\npara ver el clima en tiempo real',
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 13,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
