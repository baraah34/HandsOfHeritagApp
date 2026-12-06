// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
//
// class AddGovernmentCard extends StatefulWidget {
//   @override
//   _AddGovernmentCardState createState() => _AddGovernmentCardState();
// }
//
// class _AddGovernmentCardState extends State<AddGovernmentCard> {
//   File? imageFile;
//   String governmentName = '';
//   String description = '';
//
//   // Method to pick an image from the gallery
//   Future<void> pickImage() async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(
//       source: ImageSource.gallery,
//     );
//
//     if (pickedFile != null) {
//       setState(() {
//         imageFile = File(pickedFile.path);
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
//       child: Container(
//         padding: EdgeInsets.all(16.0),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(15.0),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               spreadRadius: 2,
//               blurRadius: 8,
//               offset: Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Display selected image or placeholder image with overlay text
//             ClipRRect(
//               borderRadius: BorderRadius.circular(15.0),
//               child: Stack(
//                 children: [
//                   imageFile != null
//                       ? Image.file(
//                     imageFile!,
//                     height: 150,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   )
//                       : Container(
//                     height: 150,
//                     width: double.infinity,
//                     color: Colors.grey[300],
//                     child: Center(
//                       child: Text(
//                         'No image selected',
//                         style: TextStyle(
//                           color: Colors.black45,
//                           fontSize: 18,
//                         ),
//                       ),
//                     ),
//                   ),
//                   // Overlay text
//                   Positioned(
//                     bottom: 8,
//                     left: 8,
//                     child: Text(
//                       governmentName.isNotEmpty ? governmentName : 'New Card',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         shadows: [
//                           Shadow(
//                             blurRadius: 10.0,
//                             color: Colors.black.withOpacity(0.7),
//                             offset: Offset(2.0, 2.0),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 16.0),
//
//             // Button to pick an image
//             ElevatedButton(
//               onPressed: pickImage,
//               child: Text('Select Image'),
//               style: ElevatedButton.styleFrom(
//                 primary: Colors.brown[700],
//                 padding: EdgeInsets.symmetric(vertical: 15.0),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//               ),
//             ),
//             SizedBox(height: 16.0),
//
//             // Input fields for government name and description
//             Text(
//               'Add New Government',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.brown[700],
//                 fontFamily: 'Georgia',
//               ),
//             ),
//             SizedBox(height: 8.0),
//             Text(
//               'Please fill in the details below to add a new government record.',
//               style: TextStyle(
//                 fontSize: 17,
//                 height: 1.5,
//                 fontFamily: 'Georgia',
//               ),
//             ),
//             SizedBox(height: 20.0),
//             TextField(
//               decoration: InputDecoration(
//                 labelText: 'Government Name',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey[200],
//               ),
//               onChanged: (value) {
//                 setState(() {
//                   governmentName = value;
//                 });
//               },
//             ),
//             SizedBox(height: 10.0),
//             TextField(
//               decoration: InputDecoration(
//                 labelText: 'Description',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey[200],
//               ),
//               maxLines: 3,
//               onChanged: (value) {
//                 setState(() {
//                   description = value;
//                 });
//               },
//             ),
//             SizedBox(height: 20.0),
//             ElevatedButton(
//               onPressed: () {
//                 // Handle add government action
//                 print('Government Name: $governmentName');
//                 print('Description: $description');
//                 if (imageFile != null) {
//                   print('Image path: ${imageFile!.path}');
//                 } else {
//                   print('No image selected.');
//                 }
//               },
//               child: Text('Add Government'),
//               style: ElevatedButton.styleFrom(
//                 primary: Colors.brown[700],
//                 padding: EdgeInsets.symmetric(vertical: 15.0),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
