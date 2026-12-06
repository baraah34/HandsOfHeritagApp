import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';

class AdminDashboard extends StatefulWidget {
  final Function onCardUpdated;

  AdminDashboard({required this.onCardUpdated});

  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _govTitleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  List<File> _pickedImages = [];
  File? _uiCardImage;

  final DatabaseReference _databaseReference = FirebaseDatabase.instance.ref().child('admin');

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _pickedImages.add(File(pickedFile.path));
      });
    }
  }

  Future<void> _pickUiCardImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _uiCardImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _addCard() async {
    double latitude = double.tryParse(_latitudeController.text) ?? 0.0;
    double longitude = double.tryParse(_longitudeController.text) ?? 0.0;

    final newCard = {
      'title': _titleController.text,
      'governmentTitle': _govTitleController.text,
      'images': _pickedImages.map((image) => image.path).toList(),
      'uiCardImage': _uiCardImage?.path,
      'description': _descriptionController.text,
      'location': {'latitude': latitude, 'longitude': longitude},
    };

    await _databaseReference.push().set(newCard);


    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Government added successfully!',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    widget.onCardUpdated();
    setState(() {
      _titleController.clear();
      _govTitleController.clear();
      _descriptionController.clear();
      _latitudeController.clear();
      _longitudeController.clear();
      _pickedImages.clear();
      _uiCardImage = null;
    });
  }


  Future<void> _deleteCard(String cardId) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete Card'),
          content: Text('Are you sure you want to delete this card?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await _databaseReference.child(cardId).remove();
                Navigator.of(context).pop();
                widget.onCardUpdated();
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildImage(String imageUrl) {
    return Image.file(
      File(imageUrl),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Icon(Icons.error, color: Colors.red);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard'),
        backgroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                'Add New Card',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),


              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.add_a_photo, color: Colors.brown),
                      SizedBox(width: 10),
                      Text("Pick Images", style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              Wrap(
                spacing: 8.0,
                children: _pickedImages.map((image) {
                  return Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                          image: DecorationImage(
                            image: FileImage(image),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: -10,
                        right: -10,
                        child: IconButton(
                          icon: Icon(Icons.remove_circle, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _pickedImages.remove(image);
                            });
                          },
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
              SizedBox(height: 16),


              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _titleController,
                        decoration: InputDecoration(labelText: 'Main Card Title'),
                      ),
                      TextField(
                        controller: _govTitleController,
                        decoration: InputDecoration(labelText: 'Government Title'),
                      ),
                      TextField(
                        controller: _descriptionController,
                        decoration: InputDecoration(labelText: 'Description'),
                      ),
                      TextField(
                        controller: _latitudeController,
                        decoration: InputDecoration(labelText: 'Latitude'),
                        keyboardType: TextInputType.number,
                      ),
                      TextField(
                        controller: _longitudeController,
                        decoration: InputDecoration(labelText: 'Longitude'),
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _addCard,
                child: Text('Add Card'),
                style: ElevatedButton.styleFrom(
                  primary: Colors.brown, // Background color
                  padding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 24.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              SizedBox(height: 16),

              // Display the current cards
              FutureBuilder<DataSnapshot>(
                future: _databaseReference.get(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  } else if (!snapshot.hasData || !snapshot.data!.exists) {
                    return Text('No cards available');
                  }

                  final cards = snapshot.data!.value as Map<dynamic, dynamic>;
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: cards.length,
                    itemBuilder: (context, index) {
                      final cardId = cards.keys.elementAt(index);
                      final card = cards[cardId];
                      return ListTile(
                        title: Text(card['title'] ?? ''),
                        subtitle: Text(card['governmentTitle'] ?? ''),
                        leading: Container(
                          width: 50,
                          height: 50,
                          child: _buildImage(card['uiCardImage'] ?? ''),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () async {
                            await _deleteCard(cardId);
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
