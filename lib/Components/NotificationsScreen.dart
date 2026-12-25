import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final Color primaryColor = const Color(0xFF536DFE);

  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'New Course Available',
      'message': 'A new Programming course is now available.',
      'time': 'Just now',
      'icon': Icons.school,
      'read': false,
    },
    {
      'title': 'Course Update',
      'message': 'Your course content has been updated.',
      'time': '2 hours ago',
      'icon': Icons.update,
      'read': false,
    },
    {
      'title': 'Payment Successful',
      'message': 'Your course payment was successful.',
      'time': 'Yesterday',
      'icon': Icons.payment,
      'read': true,
    },
    {
      'title': 'Welcome!',
      'message': 'Welcome to our E-Learning App.',
      'time': '2 days ago',
      'icon': Icons.celebration,
      'read': true,
    },
  ];

  void markAllAsRead() {
    setState(() {
      for (var notification in notifications) {
        notification['read'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read'),
      ),
    );
  }

  void openNotification(int index) {
    setState(() {
      notifications[index]['read'] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FC),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: markAllAsRead,
            child: Text(
              'Read all',
              style: TextStyle(color: primaryColor),
            ),
          ),
        ],
      ),

      body: notifications.isEmpty
          ? const Center(
        child: Text('No notifications yet'),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: notifications.length,
        separatorBuilder: (context, index) =>
        const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = notifications[index];
          final bool isRead = item['read'];

          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => openNotification(index),

            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isRead
                    ? Colors.white
                    : primaryColor.withOpacity(0.07),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isRead
                      ? Colors.transparent
                      : primaryColor.withOpacity(0.2),
                ),
              ),

              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      item['icon'],
                      color: primaryColor,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          item['message'],
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 7),

                        Text(
                          item['time'],
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (!isRead)
                    Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}