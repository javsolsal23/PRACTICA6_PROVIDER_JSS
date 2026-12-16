import 'package:flutter/material.dart';
import 'package:paisesgui/providers/paises_providers.dart';
import 'package:provider/provider.dart';

class InfoPaisGeneral extends StatelessWidget {
  const InfoPaisGeneral({super.key});

  @override
  Widget build(BuildContext context) {
    var providerPaises = Provider.of<PaisesProvider>(context);
    final pais = providerPaises.paisActual;

    if (pais == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Image.network(
              pais.imagen ?? '',
              width: 300,
              height: 200,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 50.0,
              right: 50.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pais.nombre,
                  style: const TextStyle(
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Capital: ${pais.capital}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 100, 99, 99),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Text(
                    pais.descripcion ?? '',
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}