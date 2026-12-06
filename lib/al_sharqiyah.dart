import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class AlAshrqiyahScreen extends StatefulWidget {
  @override
  _AlAshrqiyahScreenState createState() => _AlAshrqiyahScreenState();
}

class _AlAshrqiyahScreenState extends State<AlAshrqiyahScreen> {
  late GoogleMapController mapController;
  Map<String, Marker> _markers = {};
  late YoutubePlayerController _youtubeController;

  @override
  void initState() {
    super.initState();

    _youtubeController = YoutubePlayerController(
      initialVideoId: 'WV8_mhzdVDg',
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        controlsVisibleAtStart: true,
      ),
    );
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
                        'Al-Ashrqiyah',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: 'Georgia',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.0),


            CarouselSlider(
              options: CarouselOptions(
                height: 200.0,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 3),
                enlargeCenterPage: true,
                aspectRatio: 16 / 9,
                viewportFraction: 0.8,
              ),
              items: [
                'assets/alsharqiyah/1.jpg',
                'assets/alsharqiyah/2.jpg',
                'assets/alsharqiyah/3.png',
              ].map((i) {
                print('Loading image: $i');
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
                      'Crafts in Al-Ashrqiyah',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown[700],
                        fontFamily: 'Georgia',
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      'Al-Ashrqiyah is famous for its crafts such as traditional weaving, building ship and Palm frond industries of Oman. '
                          'The region boasts a variety of artisans who have honed their skills over generations, producing beautiful works that are both functional and decorative. '
                          'Visitors can explore the bustling markets and experience the vibrant cultural traditions that thrive in Al-Ashrqiyah.',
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

            // Google Map for Al-Ashrqiyah location
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location of Al-Ashrqiyah',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown[700],
                      fontFamily: 'Georgia',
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
                          target: LatLng(22.5650, 58.4059),
                          zoom: 10,
                        ),
                        onMapCreated: (controller) {
                          mapController = controller;
                          addMarker('alashrqiyah', LatLng(22.5650, 58.4059));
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
        title: 'Al-Ashrqiyah',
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
        return YoutubePlayerBuilder(
          player: YoutubePlayer(
            controller: _youtubeController,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.redAccent,
          ),
          builder: (context, player) {
            return Container(
              padding: EdgeInsets.all(16.0),
              child: player,
            );
          },
        );
      },
    );
  }
}
