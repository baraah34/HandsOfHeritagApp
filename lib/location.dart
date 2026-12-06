import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'home_screen.dart';
import 'package:firebase_database/firebase_database.dart';

const LatLng currentLocation = LatLng(23.5803, 58.4328);

class Googlemap extends StatefulWidget {
  const Googlemap({super.key});

  @override
  _GooglemapState createState() => _GooglemapState();
}

class _GooglemapState extends State<Googlemap> {
  late GoogleMapController mapController;
  Map<String, Marker> _markers = {};
  final TextEditingController _searchController = TextEditingController();

  // Firebase reference
  final DatabaseReference _placesRef = FirebaseDatabase.instance.ref('places');

  late List<Map<String, dynamic>> places = [];

  @override
  void initState() {
    super.initState();
    _loadPlacesFromFirebase();
  }

  /// Load places from Firebase
  Future<void> _loadPlacesFromFirebase() async {
    final snapshot = await _placesRef.once();
    final data = snapshot.snapshot.value as Map<dynamic, dynamic>?;

    if (data != null) {
      List<Map<String, dynamic>> fetchedPlaces = [];

      data.forEach((key, value) {
        fetchedPlaces.add({
          'name': value['name'],
          'location': LatLng(value['location']['latitude'], value['location']['longitude']),
          'info': value['info'],
          'crafts': value['crafts'],
          'image': value['image'],
        });
      });

      setState(() {
        places = fetchedPlaces;
      });
    }
  }

  /// Search Crafts or Places with Specific "craft" and "crafts" Check
  Future<void> searchCraft(String query) async {
    if (query.trim().isEmpty) return;

    // Explicit check for "craft" or "crafts"
    if (query.toLowerCase().trim() == 'craft' || query.toLowerCase().trim() == 'crafts') {
      showNoResultsDialog();
      return;
    }

    final filteredPlaces = places.where((place) {
      final name = place['name'].toString().toLowerCase();
      final crafts = place['crafts'].toString().toLowerCase();
      return name.contains(query.toLowerCase().trim()) ||
          crafts.contains(query.toLowerCase().trim());
    }).toList();

    if (filteredPlaces.isEmpty) {
      // Show No Results Dialog
      showNoResultsDialog();
      return;
    }

    final newMarkers = {for (var id in _markers.keys) if (id == 'currentLocation') id: _markers[id]!};

    for (var place in filteredPlaces) {
      final name = place['name'];
      final location = place['location'];
      final info = place['info'];
      final crafts = place['crafts'];
      final imageUrl = place['image'];

      newMarkers[name] = Marker(
        markerId: MarkerId(name),
        position: location,
        onTap: () {
          showPlaceInfo(context, name, info, crafts, imageUrl);
        },
      );
    }

    setState(() {
      _markers = newMarkers;
    });

    mapController.animateCamera(
      CameraUpdate.newLatLng(filteredPlaces.first['location']),
    );
  }

  /// Show No Results Dialog
  void showNoResultsDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('No Results Found'),
          content: Text('No results found for your search query. Please try again with a different keyword.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  /// Show Place Information in Bottom Sheet
  void showPlaceInfo(BuildContext context, String title, String info, String crafts, String imageUrl) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Center(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 20.0),
            padding: EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (imageUrl.isNotEmpty)
                  Image.asset(imageUrl, height: 150, fit: BoxFit.cover),
                SizedBox(height: 10),
                Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text(info, textAlign: TextAlign.center),
                SizedBox(height: 10),
                Text("Crafts: $crafts", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Close", style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search for crafts in Oman',
            suffixIcon: IconButton(
              icon: Icon(Icons.search),
              onPressed: () => searchCraft(_searchController.text),
            ),
          ),
        ),
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: currentLocation, zoom: 7),
        onMapCreated: (controller) {
          mapController = controller;
        },
        markers: _markers.values.toSet(),
      ),
    );
  }
}
