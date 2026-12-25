
import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  // Shared Wishlist Data
  static List<Map<String, dynamic>> wishlist = [];

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {

  final Color primaryColor = const Color(0xFF536DFE);

  // Remove Course
  void removeCourse(int index) {
    setState(() {
      WishlistScreen.wishlist.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Course removed from Wishlist'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FC),
        elevation: 0,

        title: const Text(
          'My Wishlist',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Wishlist Count
            Text(
              '${WishlistScreen.wishlist.length} Saved Courses',
              style: const TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // Wishlist Courses
            Expanded(
              child: WishlistScreen.wishlist.isEmpty

              // Empty Wishlist
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Icon(
                      Icons.favorite_border,
                      size: 85,
                      color: Colors.grey.shade400,
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'Your Wishlist is Empty',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Save your favorite courses here.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              )

              // Course List
                  : ListView.builder(
                itemCount: WishlistScreen.wishlist.length,

                itemBuilder: (context, index) {

                  final course =
                  WishlistScreen.wishlist[index];

                  final String imagePath =
                      course['Image']?.toString() ?? '';

                  return Container(
                    margin: const EdgeInsets.only(bottom: 18),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Course Image
                        Stack(
                          children: [

                            Container(
                              height: 150,
                              width: double.infinity,

                              decoration: BoxDecoration(
                                color: course['color'] ??
                                    Colors.blue.shade50,

                                borderRadius:
                                const BorderRadius.vertical(
                                  top: Radius.circular(18),
                                ),
                              ),

                              child: imagePath.isNotEmpty
                                  ? Image.asset(
                                imagePath,
                                fit: BoxFit.contain,

                                errorBuilder: (
                                    context,
                                    error,
                                    stackTrace,
                                    ) {
                                  return const Icon(
                                    Icons.image_not_supported,
                                    size: 45,
                                    color: Colors.grey,
                                  );
                                },
                              )
                                  : const Icon(
                                Icons.image,
                                size: 45,
                              ),
                            ),

                            // Remove Favorite
                            Positioned(
                              top: 10,
                              right: 10,

                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),

                                child: IconButton(
                                  onPressed: () {
                                    removeCourse(index);
                                  },

                                  icon: const Icon(
                                    Icons.favorite,
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                            ),

                            // Rating
                            Positioned(
                              bottom: 10,
                              left: 10,

                              child: Container(
                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),

                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                  BorderRadius.circular(15),
                                ),

                                child: Row(
                                  children: [

                                    const Icon(
                                      Icons.star,
                                      color: Colors.orange,
                                      size: 16,
                                    ),

                                    const SizedBox(width: 4),

                                    Text(
                                      course['rating']?.toString() ??
                                          '0',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Course Information
                        Padding(
                          padding: const EdgeInsets.all(15),

                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              Text(
                                course['title']?.toString() ?? '',
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 7),

                              Text(
                                course['teacher']?.toString() ?? '',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),

                              const SizedBox(height: 7),

                              Text(
                                course['students']?.toString() ?? '',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),

                              const SizedBox(height: 15),

                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [

                                  Text(
                                    course['price']?.toString() ?? '',
                                    style: TextStyle(
                                      color: primaryColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17,
                                    ),
                                  ),

                                  ElevatedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Selected ${course['title']}',
                                          ),
                                        ),
                                      );
                                    },

                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryColor,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(10),
                                      ),
                                    ),

                                    child: const Text('View Course'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
