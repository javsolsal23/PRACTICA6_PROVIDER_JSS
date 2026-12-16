import 'package:flutter/material.dart';
import 'package:paisesgui/providers/paises_providers.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';
import 'package:provider/provider.dart';

class InfoPaisDetalle extends StatelessWidget {
  const InfoPaisDetalle({super.key});

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);
    final pais = providerPaises.paisActual;

    if (pais == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // TO-DO
    // Añadir la información siguiente sobre el país:
    // Población (num. de habitantes), latitud y longitud.
    // Podéis combinar Column y Row para mostrar la información tabulada.

    // Antes de la información, deberemos mostrar la información sobre el tiempo en el país,
    // mediante el widget personalizado MyWeatherInfo(), que se os proporciona ya implementado.

    return SingleChildScrollView(
      child: Column(
        children: [
          MyWeatherInfo(
            latitud: pais.latitud,
            longitud: pais.longitud,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 100.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Población: '),
                    Text('${pais.poblacion}'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Latitud: '),
                    Text('${pais.latitud}'),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Longitud: '),
                    Text('${pais.longitud}'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}