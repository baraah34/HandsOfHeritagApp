
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CardData {

  static List<Map<String, dynamic>> cards = [
    {
      'title': 'Al-Dakhiliyah',
      'governmentTitle': 'Government of Al-Dakhiliyah',
      'images': ['assets/al_dakhiliyah.jpg'],
      'description': 'Description of Al-Dakhiliyah',
      'location': LatLng(23.235, 57.445),
    },
    {
      'title': 'Al-Sharqiyah',
      'governmentTitle': 'Government of Al-Sharqiyah',
      'images': ['assets/al_sharqiyah.jpg'],
      'description': 'Description of Al-Sharqiyah',
      'location': LatLng(22.929, 59.142),
    },
    {
      'title': 'Al-Batinah',
      'governmentTitle': 'Government of Al-Batinah',
      'images': ['assets/al_batinah.jpg'],
      'description': 'Description of Al-Batinah',
      'location': LatLng(23.216, 57.516),
    },
    {
      'title': 'Dhofar',
      'governmentTitle': 'Government of Dhofar',
      'images': ['assets/dofar.jpg'],
      'description': 'Description of Dhofar',
      'location': LatLng(17.015, 54.097),
    },
  ];
}
