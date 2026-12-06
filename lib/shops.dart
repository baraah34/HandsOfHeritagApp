import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ShopsPage extends StatefulWidget {
  @override
  _ShopsPageState createState() => _ShopsPageState();
}

class _ShopsPageState extends State<ShopsPage> {
  final Map<String, List<Map<String, dynamic>>> shopsByCraft = {
    'Pottery': [
      {
        'shopName': 'Omani Clay Treasures',
        'contact': '123-456-7890',
        'whatTheySell': 'Traditional Omani pottery',
        'image': 'assets/shoplogo/1.png',
        'products': [
          {'price': '\OMR10', 'image': 'assets/products/pottery1.jpg'},
          {'price': '\OMR5', 'image': 'assets/products/pottery2.jpg'},
          {'price': '\OMR6', 'image': 'assets/products/pottery3.png'},
        ],
      },
      {
        'shopName': 'Desert Clay Studio',
        'contact': '321-654-0987',
        'whatTheySell': 'Historical Omani pottery',
        'image': 'assets/shoplogo/2.png',
        'products': [
          {'price': '\OMR6', 'image': 'assets/products/pottery4.png'},
          {'price': '\OMR12', 'image': 'assets/products/pottery5.png'},
          {'price': '\OMR4', 'image': 'assets/products/pottery6.png'},
        ],
      },
      {
        'shopName': 'Timeless Ceramics',
        'contact': '456-789-0123',
        'whatTheySell': 'Modern Omani pottery ',
        'image': 'assets/shoplogo/3.png',
        'products': [
          {'price': '\OMR19', 'image': 'assets/products/pottery7.png'},
          {'price': '\OMR15', 'image': 'assets/products/pottery8.png'},
          {'price': '\OMR15', 'image': 'assets/products/pottery9.png'},
        ],
      },
    ],
    'Palm Leaf Crafts': [
      {
        'shopName': 'Palm Weave Wonders',
        'contact': '234-567-8901',
        'whatTheySell': 'Handcrafted palm leaf baskets',
        'image': 'assets/shoplogo/4.png',
        'products': [
          {'price': '\OMR10', 'image': 'assets/products/palm1.png'},
          {'price': '\OMR12', 'image': 'assets/products/palm2.png'},
          {'price': '\OMR8', 'image': 'assets/products/palm3.png'},
        ],
      },
      {
        'shopName': 'Omani Palmworks',
        'contact': '432-109-8765',
        'whatTheySell': 'Traditional Omani palm leaf mats',
        'image': 'assets/shoplogo/5.png',
        'products': [
          {'price': '\OMR10', 'image': 'assets/products/palm4.png'},
          {'price': '\OMR9', 'image': 'assets/products/palm5.png'},
          {'price': '\OMR8', 'image': 'assets/products/palm6.png'},
        ],
      },
      {
        'shopName': 'Leaf & Frond Creations',
        'contact': '567-890-1234',
        'whatTheySell': 'Decorative palm leaf items',
        'image': 'assets/shoplogo/6.png',
        'products': [
          {'price': '\OMR12', 'image': 'assets/products/palm7.png'},
          {'price': '\OMR7', 'image': 'assets/products/palm8.png'},
          {'price': '\OMR11', 'image': 'assets/products/palm9.png'},
        ],
      },
    ],
    'Jewelry': [
      {
        'shopName': 'Oman Treasures & Jewels',
        'contact': '345-678-9012',
        'whatTheySell': 'Omani silver and gemstone jewelry',
        'image': 'assets/shoplogo/7.png',
        'products': [
          {'price': '\OMR10', 'image': 'assets/products/j1.png'},
          {'price': '\OMR8', 'image': 'assets/products/j2.png'},
          {'price': '\OMR11', 'image': 'assets/products/j3.png'},
        ],
      },
      {
        'shopName': 'Mirage Jewels',
        'contact': '654-321-0987',
        'whatTheySell': 'Exquisite Omani jewelry',
        'image': 'assets/shoplogo/8.png',
        'products': [
          {'price': '\OMR15', 'image': 'assets/products/j4.png'},
          {'price': '\OMR17', 'image': 'assets/products/j5.png'},
          {'price': '\OMR13', 'image': 'assets/products/j6.png'},
        ],
      },
      {
        'shopName': 'The Sultan\'s Gems',
        'contact': '789-012-3456',
        'whatTheySell': 'Rare Omani gemstones',
        'image': 'assets/shoplogo/9.png',
        'products': [
          {'price': '\OMR15', 'image': 'assets/products/j7.png'},
          {'price': '\OMR25', 'image': 'assets/products/j8.png'},
          {'price': '\OMR10', 'image': 'assets/products/j9.png'},
        ],
      },
    ],
  };


  String? selectedShop;

  // Firebase reference
  final FirebaseDatabase _database = FirebaseDatabase.instance;
  late DatabaseReference _shopsRef;

  @override
  void initState() {
    super.initState();
    _shopsRef = _database.ref().child('shops');
  }

  Future<void> saveShopToFirebase(String craftCategory, Map<String, dynamic> shop) async {
    try {
      await _shopsRef.child(craftCategory).push().set(shop);
    } catch (e) {
      print("Error saving shop to Firebase: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 3,
        centerTitle: true,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Discover Omani Craft Shops\nWhere Tradition Meets Artistry',
            style: TextStyle(
              color: Colors.brown[700],
              fontFamily: 'Georgia',
              fontWeight: FontWeight.bold,
              fontSize: 19,
              letterSpacing: 0.5,
              height: 1.3, // Adjusts line height
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: shopsByCraft.entries.map((entry) {
            final craft = entry.key;
            final shops = entry.value;


            for (var shop in shops) {
              saveShopToFirebase(craft, shop);
            }

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    craft,
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                  SizedBox(height: 8),
                  Container(
                    height: MediaQuery.of(context).size.height * 0.35,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: shops.length,
                      itemBuilder: (context, index) {
                        final shop = shops[index];
                        bool isSelected = selectedShop == shop['shopName'];

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                selectedShop = null;
                              } else {
                                selectedShop = shop['shopName'];
                              }
                            });
                          },
                          child: AnimatedContainer(
                            width: isSelected ? MediaQuery.of(context).size.width * 0.8 : 160,
                            height: isSelected ? MediaQuery.of(context).size.height * 0.5 : MediaQuery.of(context).size.height * 0.35,
                            duration: Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            child: Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              color: Colors.brown[400],
                              elevation: isSelected ? 10 : 5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  if (!isSelected) ...[
                                    Container(
                                      margin: EdgeInsets.only(top: 16),
                                      child: ClipOval(
                                        child: Image.asset(
                                          shop['image']!,
                                          fit: BoxFit.cover,
                                          width: 70,
                                          height: 70,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 12.0, bottom: 8.0),
                                      child: Text(
                                        shop['shopName']!,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                      child: Text(
                                        shop['whatTheySell']!,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white70,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                      child: Text(
                                        'Contact: ${shop['contact']}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white70,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ] else ...[

                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              shop['shopName']!,
                                              style: TextStyle(
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            SizedBox(height: 8),
                                            Text(
                                              shop['whatTheySell']!,
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.white70,
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            Expanded(
                                              child: CarouselSlider(
                                                options: CarouselOptions(
                                                  viewportFraction: 1.0,
                                                  height: MediaQuery.of(context).size.height * 0.35,
                                                  autoPlay: true,
                                                  enlargeCenterPage: true,
                                                ),
                                                items: shop['products']!.map<Widget>((product) {
                                                  return Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius: BorderRadius.circular(20),
                                                        child: Image.asset(
                                                          product['image']!,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      Positioned(
                                                        bottom: 10,
                                                        right: 10,
                                                        child: Container(
                                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                                          decoration: BoxDecoration(
                                                            color: Colors.black54,
                                                            borderRadius: BorderRadius.circular(12),
                                                          ),
                                                          child: Text(
                                                            product['price']!,
                                                            style: TextStyle(
                                                              fontSize: 18,
                                                              color: Colors.white,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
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
          }).toList(),
        ),
      ),
    );
  }
}
