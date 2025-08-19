import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rentalapp/core/constants/carshowingcard.dart';
import 'package:rentalapp/core/constants/colors.dart';
import 'package:rentalapp/core/constants/hoeizontalview.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Container(
            // Gradient background
            decoration: const BoxDecoration(
              gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomRight,
                colors: [
                  Color.fromARGB(255, 255, 255, 255),
                  Color.fromARGB(255, 26, 65, 78),
                  Color.fromARGB(255, 20, 50, 60),
                ],
              ),
            ),
            child: Column(
              children: [
                // Top bar
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const Icon(CupertinoIcons.line_horizontal_3, size: 30),
                      Row(
                        children: [
                          const Icon(CupertinoIcons.location_solid),
                          Text(
                            "Chennai,Tamilnadu",
                            style: GoogleFonts.poppins(
                              color: const Color.fromARGB(255, 0, 0, 0),
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        ],
                      ),
                      const CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage(
                          "https://static.vecteezy.com/system/resources/thumbnails/005/346/410/small_2x/close-up-portrait-of-smiling-handsome-young-caucasian-man-face-looking-at-camera-on-isolated-light-gray-studio-background-photo.jpg",
                        ),
                      )
                    ],
                  ),
                ),

                // Title
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 50, left: 10),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: Text(
                              "Let's Find Your Favourite",
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w600,
                                color: Color.fromARGB(255, 22, 22, 22),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 180),
                            child: Text(
                              "Car Here",
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w600,
                                color: Color.fromARGB(255, 11, 11, 11),
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),

                // Search bar
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey[600]),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search here",
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                      Icon(Icons.mic, color: Colors.grey[600]),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ✅ Trending brands header (fixed spacing)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Trending Brands",
                        style: GoogleFonts.poppins(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "view all",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Icon(
                            CupertinoIcons.right_chevron,
                            size: 15,
                            color: Colors.white,
                          ),
                        ],
                      )
                    ],
                  ),
                ),

                // Horizontal brand scroll
                Container(
                  height: 100,
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var brand in [
                          {'img': 'images/mercedes.png', 'name': 'Mercedes'},
                          {'img': 'images/audi.png', 'name': 'Audi'},
                          {'img': 'images/suzuki.png', 'name': 'Suzuki'},
                          {'img': 'images/honda.jpg', 'name': 'Honda'},
                          {'img': 'images/renault.png', 'name': 'Renault'},
                        ])
                          Container(
                            width: 100,
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 255, 255, 255),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 4,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Image.asset(
                                  brand['img']!,
                                  height: 30,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  brand['name']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // ✅ New Cars header (fixed spacing)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "New Cars",
                        style: GoogleFonts.poppins(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "view all",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Icon(
                            CupertinoIcons.right_chevron,
                            size: 15,
                            color: Colors.white,
                          ),
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Car cards
                Column(
                  children: const [
                    CarCard(
                      imagePath: "images/VENUE.png",
                      carName: "Hyundai Venue",
                      price: "\$450  /day",
                      rating: 4.5,
                    ),
                    SizedBox(height: 20),
                    CarCard(
                      imagePath: "images/swiftt.png",
                      carName: "Tata Nexon",
                      price: "\$250  /day",
                      rating: 4.2,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
