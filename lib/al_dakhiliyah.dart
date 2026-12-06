import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class AlDakhiliyahScreen extends StatefulWidget {
  @override
  _AlDakhiliyahScreenState createState() => _AlDakhiliyahScreenState();
}

class _AlDakhiliyahScreenState extends State<AlDakhiliyahScreen> {
  late GoogleMapController mapController;
  Map<String, Marker> _markers = {};
  late YoutubePlayerController _youtubeController;

  @override
  void initState() {
    super.initState();

    _youtubeController = YoutubePlayerController(
      initialVideoId: '3I8BknAIsts',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );

    addMarker('aldakhiliyah', LatLng(22.9333, 57.5333));
  }

  @override
  void dispose() {
    _youtubeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            Stack(
              children: [
                Container(
                  height: 150.0,
                  decoration: BoxDecoration(
                    color: Colors.brown[300],
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30.0),
                      bottomRight: Radius.circular(30.0),
                    ),
                  ),
                ),
                Positioned(
                  left: 20.0,
                  bottom: 20.0,
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      SizedBox(width: 10.0),
                      Text(
                        'Al-Dakhiliyah',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: 'Georgia', // Custom font
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.0),

            // Automatic Image Slider
            CarouselSlider(
              options: CarouselOptions(
                height: 250.0,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 3),
                enlargeCenterPage: true,
                aspectRatio: 16 / 9,
                viewportFraction: 0.8,
              ),
              items: [
                'assets/aldakhiliyah/1.jpg',
                'assets/aldakhiliyah/2.jpg',
                'assets/aldakhiliyah/3.jpg',
              ].map((i) {
                return Builder(
                  builder: (BuildContext context) {
                    return Container(
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.0),
                        image: DecorationImage(
                          image: AssetImage(i),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 20.0),


            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Crafts in Al-Dakhiliyah',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown[700],
                        fontFamily: 'Georgia', // Custom font
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      'Al-Dakhiliyah is renowned for its traditional crafts, including pottery, weaving, metalwork, and rose water making. '
                          'The region\'s artisans create beautiful and functional items that reflect the rich cultural heritage of Oman. '
                          'Visitors can explore local markets and workshops to witness the craftsmanship firsthand and purchase unique souvenirs.',
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.5,
                        fontFamily: 'Georgia',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.0),

            // Google Map for Al-Dakhiliyah location
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location of Al-Dakhiliyah',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[700],
                      fontFamily: 'Georgia', // Custom font
                    ),
                  ),
                  SizedBox(height: 8.0),
                  Container(
                    height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15.0),
                      child: GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: LatLng(22.9333, 57.5333),
                          zoom: 10, // Zoom level
                        ),
                        onMapCreated: (controller) {
                          mapController = controller;
                        },
                        markers: _markers.values.toSet(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.0),
          ],
        ),
      ),
    );
  }

  Future<void> addMarker(String id, LatLng location) async {
    var marker = Marker(
      markerId: MarkerId(id),
      position: location,
      infoWindow: InfoWindow(
        title: 'Al-Dakhiliyah',
        snippet: 'Tap here to watch a video',
        onTap: () {
          _showVideo(context);
        },
      ),
    );

    setState(() {
      _markers[id] = marker;
    });
  }

  void _showVideo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              height: 400,
              child: Column(
                children: [
                  Expanded(
                    child: YoutubePlayer(
                      controller: _youtubeController,
                      showVideoProgressIndicator: true,
                      progressIndicatorColor: Colors.redAccent,
                    ),
                  ),
                  // ElevatedButton(
                  //   onPressed: () {
                  //     Navigator.pop(context); // Close the modal
                  //   },
                  //   child: Text('Close Video'),
                  // ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
