
import 'package:flutter/material.dart';

class CourseDetailScreen extends StatelessWidget {
  final Map<String, dynamic> course;

  const CourseDetailScreen({
    super.key,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      appBar: AppBar(
        title: const Text('Course Detail'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Course Image
            Stack(
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: course['color'],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    course['icon'],
                    size: 100,
                    color: const Color(0xFF536DFE),
                  ),
                ),

                Positioned(
                  top: 15,
                  right: 15,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Course Category
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFE9E4FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                course['category'],
                style: const TextStyle(
                  color: Color(0xFF536DFE),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Course Title
            Text(
              course['title'],
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Instructor
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE9E4FF),
                child: Icon(
                  Icons.person,
                  color: Color(0xFF536DFE),
                ),
              ),
              title: Text(
                course['teacher'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text('Course Instructor'),
            ),

            const Divider(),

            const SizedBox(height: 15),

            // Course Information
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _infoItem(
                  Icons.star,
                  course['rating'].toString(),
                  'Rating',
                  Colors.orange,
                ),

                _infoItem(
                  Icons.people,
                  course['students'],
                  'Students',
                  Colors.blue,
                ),

                _infoItem(
                  Icons.play_circle,
                  '25',
                  'Lessons',
                  Colors.green,
                ),
              ],
            ),

            const SizedBox(height: 25),

            // About Course
            const Text(
              'About This Course',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'This course helps you develop your knowledge '
                  'and practical skills. Learn step by step from '
                  'an experienced instructor and improve your '
                  'professional skills.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 25),

            // What You Will Learn
            const Text(
              'What You Will Learn',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _learnItem('Understand the basic concepts'),
            _learnItem('Practice with real projects'),
            _learnItem('Improve your professional skills'),
            _learnItem('Build your own portfolio'),

            const SizedBox(height: 30),

            // Price and Buy Now
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Course Price',
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      course['price'],
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF536DFE),
                      ),
                    ),
                  ],
                ),

                ElevatedButton(
                  onPressed: () {
                    // Navigate to Payment Screen
                    Navigator.pushNamed(
                      context,
                      '/payment',
                      arguments: course,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF536DFE),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Buy Now'),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Information Item
  Widget _infoItem(
      IconData icon,
      String value,
      String label,
      Color color,
      ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 25),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // Learning Item
  Widget _learnItem(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}
