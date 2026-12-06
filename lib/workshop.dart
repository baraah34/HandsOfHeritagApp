import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:firebase_database/firebase_database.dart';

class WorkshopPage extends StatelessWidget {
  final GlobalKey _potteryKey = GlobalKey();
  final GlobalKey _threeDKey = GlobalKey();

  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  WorkshopPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('Workshops'),
          centerTitle: true,
          backgroundColor: const Color(0xFF5E4B40),
          actions: [
            IconButton(
              icon: const Icon(Icons.calendar_today),
              onPressed: () {
                _showWorkshopDates(context);
              },
            ),
          ],
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: "Pottery"),
              Tab(text: "3D Design"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildWorkshopSectionWithIntro(
              context,
              "Interested in Crafts?",
              "Pottery Studio",
              "Join us for pottery classes and create your own masterpiece.",
              _potteryKey,
              [
                'assets/workshop.png',
                'assets/workshop1.png',
                'assets/workshop2.png',
              ],
              "Location: Pottery Studio, Muscat, Oman\nDates: 10-15 Dec\nTime: 2:00 PM - 5:00 PM\nPrice: 60 OMR\nContact Number: +968 92672111",
              "pottery",
            ),
            _buildWorkshopSectionWithIntro(
              context,
              "Are you Craftsmen?",
              "3D Design Courses",
              "We offer a variety of 3D design courses for different skill levels.",
              _threeDKey,
              [
                'assets/workshop4.png',
                'assets/workshop5.jpg',
                'assets/workshop6.jpeg',
              ],
              "Location: 3D Design Lab, Muscat, Oman\nDates: 20-25 Dec\nTime: 10:00 AM - 2:00 PM\nPrice: 70 OMR\nContact Number: +968 92672148",
              "threeD",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkshopSectionWithIntro(
      BuildContext context,
      String introText,
      String title,
      String description,
      Key sectionKey,
      List<String> imagePaths,
      String details,
      String workshopType) {
    saveWorkshopToFirebase(title, description, details, imagePaths, workshopType);

    return SingleChildScrollView(
      key: sectionKey,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            introText,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: const TextStyle(fontSize: 18, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          _buildImageCarousel(imagePaths),
          const SizedBox(height: 20),
          _buildWorkshopDetails(details),
          const SizedBox(height: 20),
          if (workshopType == "pottery")
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Watch this video to explore the art of pottery and learn how you can create your own masterpiece!",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                _buildYouTubePlayer("https://www.youtube.com/watch?v=B6sNBPZCkpo"),
              ],
            ),
          if (workshopType == "threeD")
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Discover the world of 3D design with this tutorial and start your creative journey today!",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                _buildYouTubePlayer("https://www.youtube.com/watch?v=gAKJ1Axgsf8"),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildYouTubePlayer(String videoUrl) {
    final String? videoId = YoutubePlayer.convertUrlToId(videoUrl);

    if (videoId == null) {
      return const Text(
        "Invalid YouTube URL",
        style: TextStyle(color: Colors.red, fontSize: 16),
      );
    }

    return YoutubePlayer(
      controller: YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
        ),
      ),
      showVideoProgressIndicator: true,
      progressColors: ProgressBarColors(
        playedColor: Colors.red,
        handleColor: Colors.redAccent,
      ),
    );
  }

  Widget _buildImageCarousel(List<String> imagePaths) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imagePaths.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              imagePaths[index],
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWorkshopDetails(String details) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          details,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
      ),
    );
  }

  void _showWorkshopDates(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF5E4B40), Color(0xFFD1BFA9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "December",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    Text("Sun"),
                    Text("Mon"),
                    Text("Tue"),
                    Text("Wed"),
                    Text("Thu"),
                    Text("Fri"),
                    Text("Sat"),
                  ],
                ),
                const SizedBox(height: 10),
                _buildCalendar(context),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Color(0xFF5E4B40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCalendar(BuildContext context) {
    final workshopDates = {
      10: {'name': 'Pottery Workshop', 'time': '2:00 PM - 5:00 PM'},
      20: {'name': '3D Design Workshop', 'time': '10:00 AM - 2:00 PM'},
    };

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: 31,
      itemBuilder: (context, index) {
        final day = index + 1;
        final isWorkshopDay = workshopDates.containsKey(day);
        return InkWell(
          onTap: () {
            if (isWorkshopDay) {
              _showWorkshopDetailsDialog(
                context,
                workshopDates[day]!['name']!,
                workshopDates[day]!['time']!,
              );
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: isWorkshopDay ? Color(0xFF5E4B40) : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.black12),
            ),
            child: Center(
              child: Text(
                day.toString(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isWorkshopDay ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showWorkshopDetailsDialog(BuildContext context, String name, String time) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(name),
          content: Text('Time: $time'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void saveWorkshopToFirebase(String title, String description, String details, List<String> imagePaths, String workshopType) {}
}
