import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'government_detail_screen.dart';
import 'package:project/al_batinah.dart';
import 'package:project/al_sharqiyah.dart';
import 'package:project/al_dakhiliyah.dart';
import 'package:project/dofar.dart';
import 'package:project/shops.dart';
import 'package:project/workshop.dart';
import 'location.dart';
import 'card_data.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeContent(),
    Googlemap(),
    ShopsPage(),
    WorkshopPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE9D7AE),
      appBar: AppBar(
        backgroundColor: Color(0xFFE9D7AE),
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Color(0xFFE9D7AE),
        color: Colors.brown[500]!,
        buttonBackgroundColor: Colors.brown[400],
        height: 60,
        index: _selectedIndex,
        items: <Widget>[
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.location_on, size: 30, color: Colors.white),
          Icon(Icons.store, size: 30, color: Colors.white),
          SvgPicture.asset(
            'assets/workshop.svg',
            width: 30,
            height: 30,
          ),
        ],
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  @override
  _HomeContentState createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final DatabaseReference _databaseReference =
  FirebaseDatabase.instance.ref().child('admin');

  List<dynamic> _combinedCards = [];

  @override
  void initState() {
    super.initState();
    _fetchCards();
  }

  Future<void> _fetchCards() async {
    try {
      DataSnapshot snapshot = await _databaseReference.get();

      if (snapshot.exists) {
        final cardsValue = snapshot.value;

        if (cardsValue is Map) {
          final firebaseCards = cardsValue.entries.map((entry) {
            final cardData = entry.value;

            // Correctly parse location fields
            final location = cardData['location'] ?? {};
            final double latitude =
                double.tryParse(location['latitude']?.toString() ?? '') ?? 0.0;
            final double longitude =
                double.tryParse(location['longitude']?.toString() ?? '') ?? 0.0;

            return {
              'title': cardData['title'],
              'governmentTitle': cardData['governmentTitle'],
              'description': cardData['description'],
              'images': List<String>.from(cardData['images'] ?? []),
              'locationLat': latitude,
              'locationLng': longitude,
            };
          }).toList();

          setState(() {
            _combinedCards = [...CardData.cards, ...firebaseCards];
          });
        }
      }
    } catch (e) {
      print('Error fetching cards: $e');
    }
  }

  Widget _buildImage(String? imagePath) {
    if (imagePath == null || imagePath.isEmpty) {
      return _placeholderImage();
    }

    final file = File(imagePath);
    if (file.existsSync()) {
      return Image.file(
        file,
        height: 150,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _placeholderImage();
        },
      );
    } else {
      return Image.asset(
        imagePath,
        height: 150,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _placeholderImage();
        },
      );
    }
  }

  Widget _placeholderImage() {
    return Container(
      height: 150,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        'Image not available',
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            "Oman Governments",
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Colors.brown,
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: _combinedCards.isEmpty
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
              itemCount: _combinedCards.length,
              itemBuilder: (context, index) {
                final cardDataItem = _combinedCards[index];

                return GestureDetector(
                  onTap: () {
                    switch (cardDataItem['title']) {
                      case 'Al-Dakhiliyah':
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AlDakhiliyahScreen(),
                          ),
                        );
                        break;
                      case 'Al-Sharqiyah':
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AlAshrqiyahScreen(),
                          ),
                        );
                        break;
                      case 'Al-Batinah':
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AlBatinahScreen(),
                          ),
                        );
                        break;
                      case 'Dhofar':
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DofarScreen(),
                          ),
                        );
                        break;
                      default:
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                GovernmentDetailScreen(
                                  title: cardDataItem['title'] ?? 'No Title',
                                  governmentTitle:
                                  cardDataItem['governmentTitle'] ?? '',
                                  description:
                                  cardDataItem['description'] ?? '',
                                  imageUrls: List<String>.from(
                                      cardDataItem['images'] ?? []),
                                  location: LatLng(
                                    cardDataItem['locationLat'] ?? 0.0,
                                    cardDataItem['locationLng'] ?? 0.0,
                                  ),
                                ),
                          ),
                        );
                        break;
                    }
                  },
                  child: Card(
                    margin: EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(
                        children: [
                          _buildImage(
                            cardDataItem['images'].isNotEmpty
                                ? cardDataItem['images'][0]
                                : null,
                          ),
                          Container(
                            height: 150,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black.withOpacity(0.4),
                                  Colors.transparent
                                ],
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                              ),
                            ),
                            child: Text(
                              cardDataItem['title'] ?? 'No Title',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
