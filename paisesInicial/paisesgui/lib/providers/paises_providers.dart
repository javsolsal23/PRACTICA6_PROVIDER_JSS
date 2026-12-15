import 'package:flutter/foundation.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/domain/entities/pais.dart';

class PaisesProvider extends ChangeNotifier {
  final _paisesRepository = PaisesRepository(Config.urlApi);

  List<Continente>? listaContinentes;
  List<Pais>? listaPaises;
  Pais? paisActual;

  String? _continenteActual;
  String? _nombrePaisActual;

  PaisesProvider() {
    // En el momento que creamos el provider
    // habrá que cargar la lista de continentes
    _cargarContinentes();
  }

  String get nombrePaisActual {
    return _nombrePaisActual!;
  }

  set continenteActual(String nombreContinente) {
    // Actualizamos el continente actual
    if (_continenteActual == null || _continenteActual != nombreContinente) {
      listaPaises = null; // Mostramos el indicador de progreso mientras se cargan los nuevos países
      _continenteActual = nombreContinente;

      // Cargamos la lista de países del continente
      _cargarPaises(nombreContinente);
    }
  }

  set nombrePaisActual(String nombrePais) {
    // Actualizamos el país actual
    if (_nombrePaisActual == null || _nombrePaisActual != nombrePais) {
      _nombrePaisActual = nombrePais;

      paisActual = null;

      // Cargamos la información del país
      _cargarPais(nombrePais);
    }
  }

  void _cargarContinentes() async {
    // Obtenemos los continentes desde el repositorio
    listaContinentes = await _paisesRepository.getContinentes();

    notifyListeners();
  }

  void _cargarPaises(String nombreContinente) async {
    // Cargamos la lista de países y Actualizamos el estado
    listaPaises = await _paisesRepository.getPaises(nombreContinente);

    // Y notificamos a todos los listener suscritos al Provider
    notifyListeners();
  }

  void _cargarPais(String nombrePais) async {
    // Obtenemos la información sobre el país a través del repositorio,
    // y actualizamos el país actual
    paisActual = await _paisesRepository.infoPais(nombrePais);

    // Notificamos a todos los widgets suscritos
    notifyListeners();
  }
}