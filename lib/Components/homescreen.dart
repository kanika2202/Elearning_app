
import 'package:flutter/material.dart';

import 'package:elearning/Components/CourseDetailScreen.dart';
import 'package:elearning/Components/PaymentScreen.dart';
import 'package:elearning/Components/WishlistScreen.dart';
import 'package:elearning/Components/ProfileScreen.dart';

class homescreen extends StatefulWidget {
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  int selectedCategory = 0;
  int selectedIndex = 0;

  // Categories
  final List<String> categories = [
    'All',
    'Design',
    'Programming',
    'Business',
    'Marketing',
  ];

  // Course Data
  final List<Map<String, dynamic>> courses = [
    {
      'title': 'UI/UX Design',
      'teacher': 'Sarah Johnson',
      'price': '\$25.00',
      'students': '2.5k Students',
      'Image': 'assets/images/img_1.png',
      'color': const Color(0xFFE9E4FF),
      'category': 'Design',
      'rating': '4.9',
    },
    {
      'title': 'Flutter Development',
      'teacher': 'David Smith',
      'price': '\$35.00',
      'students': '3.2k Students',
      'Image': 'assets/images/img_1.png',
      'color': const Color(0xFFE0F2FE),
      'category': 'Programming',
      'rating': '4.8',
    },
    {
      'title': 'Web Development',
      'teacher': 'Michael Brown',
      'price': '\$30.00',
      'students': '1.8k Students',
      'Image': 'assets/images/img_1.png',
      'color': const Color(0xFFFFEAD5),
      'category': 'Programming',
      'rating': '4.7',
    },
    {
      'title': 'Digital Marketing',
      'teacher': 'Emma Wilson',
      'price': '\$20.00',
      'students': '1.2k Students',
      'Image': 'assets/images/img_1.png',
      'color': const Color(0xFFFFE4E6),
      'category': 'Marketing',
      'rating': '4.8',
    },
    {
      'title': 'Business Management',
      'teacher': 'John Smith',
      'price': '\$28.00',
      'students': '1.5k Students',
      'Image': 'assets/images/img_1.png',
      'color': const Color(0xFFE0F2E9),
      'category': 'Business',
      'rating': '4.9',
    },
    {
      'title': 'Graphic Design',
      'teacher': 'Anna Lee',
      'price': '\$22.00',
      'students': '2.1k Students',
      'Image': 'assets/images/img_1.png',
      'color': const Color(0xFFFFF1D6),
      'category': 'Design',
      'rating': '4.8',
    },
  ];

  @override
  Widget build(BuildContext context) {

    // Filter Courses
    final filteredCourses = selectedCategory == 0
        ? courses
        : courses.where((course) {
      return course['category'] ==
          categories[selectedCategory];
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      body: selectedIndex == 2
          ? const WishlistScreen()
          : selectedIndex == 3
          ? const ProfileScreen()
          : SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 1. Header
              Row(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFFE3E9FF),
                    child: Icon(
                      Icons.person,
                      color: Color(0xFF536DFE),
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome Back!',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Kanika',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.notifications_none,
                      size: 28,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // 2. Search
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search courses...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // 3. Banner
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF536DFE),
                          Color(0xFF845EC2),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'ONLINE LEARNING',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),

                              const SizedBox(height: 10),

                              const Text(
                                'Learn New Skills\nAnytime, Anywhere!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 15),

                              ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    selectedCategory = 0;
                                  });
                                },
                                child: const Text('Explore Now'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Positioned(
                    right: 15,
                    top: 35,
                    child: Icon(
                      Icons.menu_book_rounded,
                      size: 75,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // 4. Categories
              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 45,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,

                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = index;
                        });
                      },

                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),

                        decoration: BoxDecoration(
                          color: selectedCategory == index
                              ? const Color(0xFF536DFE)
                              : Colors.white,
                          borderRadius:
                          BorderRadius.circular(20),
                        ),

                        child: Text(
                          categories[index],
                          style: TextStyle(
                            color: selectedCategory == index
                                ? Colors.white
                                : Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              // 5. Popular Courses Title
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Popular Courses',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      setState(() {
                        selectedCategory = 0;
                      });
                    },
                    child: const Text('See All'),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // 6. Popular Courses GridView
              GridView.builder(
                itemCount: filteredCourses.length,
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.65,
                ),

                itemBuilder: (context, index) {
                  final course = filteredCourses[index];

                  final String imagePath =
                      course['Image']?.toString() ?? '';

                  // Check Wishlist
                  final bool isSaved =
                  WishlistScreen.wishlist.any(
                        (item) =>
                    item['title'] == course['title'],
                  );

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(16),
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        // Course Image with Stack
                        Stack(
                          children: [
                            Container(
                              height: 100,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: course['color'],
                                borderRadius:
                                const BorderRadius.vertical(
                                  top: Radius.circular(16),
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
                                  return const Center(
                                    child: Icon(
                                      Icons.image_not_supported,
                                      size: 40,
                                      color: Colors.grey,
                                    ),
                                  );
                                },
                              )
                                  : const Center(
                                child: Icon(
                                  Icons.image,
                                  size: 40,
                                ),
                              ),
                            ),

                            // Favorite Icon
                            Positioned(
                              top: 5,
                              right: 5,
                              child: Container(
                                decoration:
                                const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),

                                child: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      final index =
                                      WishlistScreen
                                          .wishlist
                                          .indexWhere(
                                            (item) =>
                                        item['title'] ==
                                            course['title'],
                                      );

                                      if (index != -1) {
                                        // Remove Wishlist
                                        WishlistScreen
                                            .wishlist
                                            .removeAt(index);
                                      } else {
                                        // Add Wishlist
                                        WishlistScreen
                                            .wishlist
                                            .add(course);
                                      }
                                    });

                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          isSaved
                                              ? 'Removed from Wishlist'
                                              : 'Added to Wishlist',
                                        ),
                                        duration:
                                        const Duration(
                                          seconds: 1,
                                        ),
                                      ),
                                    );
                                  },

                                  icon: Icon(
                                    isSaved
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: Colors.red,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),

                            // Rating
                            Positioned(
                              left: 8,
                              bottom: 8,
                              child: Container(
                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),

                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                  BorderRadius.circular(10),
                                ),

                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.orange,
                                      size: 14,
                                    ),

                                    const SizedBox(width: 3),

                                    Text(
                                      course['rating']
                                          ?.toString() ??
                                          '0',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Course Information
                        Expanded(
                          child: Padding(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 8,
                            ),

                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [

                                // ListTile
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,

                                  title: Text(
                                    course['title']
                                        ?.toString() ??
                                        '',
                                    maxLines: 2,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),

                                  subtitle: Text(
                                    course['teacher']
                                        ?.toString() ??
                                        '',
                                    maxLines: 1,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),

                                Text(
                                  course['students']
                                      ?.toString() ??
                                      '',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey,
                                  ),
                                ),

                                Text(
                                  course['price']
                                      ?.toString() ??
                                      '',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF536DFE),
                                  ),
                                ),

                                const Spacer(),

                                // Detail and Buy Now Buttons
                                Row(
                                  children: [

                                    // Detail
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  CourseDetailScreen(
                                                    course: course,
                                                  ),
                                            ),
                                          );
                                        },

                                        style: OutlinedButton
                                            .styleFrom(
                                          padding: EdgeInsets.zero,
                                          minimumSize:
                                          const Size(0, 32),
                                        ),

                                        child: const Text(
                                          'Detail',
                                          style: TextStyle(
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(width: 5),

                                    // Buy Now
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  PaymentScreen(
                                                    course: course,
                                                  ),
                                            ),
                                          );
                                        },

                                        style: ElevatedButton
                                            .styleFrom(
                                          padding: EdgeInsets.zero,
                                          minimumSize:
                                          const Size(0, 32),
                                          backgroundColor:
                                          const Color(
                                              0xFF536DFE),
                                          foregroundColor:
                                          Colors.white,
                                        ),

                                        child: const Text(
                                          'Buy Now',
                                          style: TextStyle(
                                            fontSize: 10,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 5),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      // 7. Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: const Color(0xFF536DFE),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            label: 'My Courses',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Wishlist',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
