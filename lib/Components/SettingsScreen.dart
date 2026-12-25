import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final Color primaryColor = const Color(0xFF536DFE);

  bool pushNotifications = true;
  bool emailNotifications = false;
  bool darkMode = false;

  Widget settingSwitch(
      IconData icon,
      String title,
      String subtitle,
      bool value,
      Function(bool) onChanged,
      ) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeColor: primaryColor,

      secondary: Icon(
        icon,
        color: primaryColor,
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),

      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget settingItem(
      IconData icon,
      String title,
      VoidCallback onTap,
      ) {
    return ListTile(
      onTap: onTap,

      leading: Icon(
        icon,
        color: primaryColor,
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      ),

      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 15,
        color: Colors.grey,
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F8FC),
        elevation: 0,

        iconTheme: const IconThemeData(
          color: Colors.black,
        ),

        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Preferences',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [

                  settingSwitch(
                    Icons.notifications_active,
                    'Push Notifications',
                    'Receive notifications on your device',
                    pushNotifications,
                        (value) {
                      setState(() {
                        pushNotifications = value;
                      });
                    },
                  ),

                  const Divider(height: 1, indent: 65),

                  settingSwitch(
                    Icons.email_outlined,
                    'Email Notifications',
                    'Receive updates through email',
                    emailNotifications,
                        (value) {
                      setState(() {
                        emailNotifications = value;
                      });
                    },
                  ),

                  const Divider(height: 1, indent: 65),

                  settingSwitch(
                    Icons.dark_mode_outlined,
                    'Dark Mode',
                    'Change app appearance preference',
                    darkMode,
                        (value) {
                      setState(() {
                        darkMode = value;
                      });

                      showMessage(
                        value
                            ? 'Dark Mode preference enabled'
                            : 'Dark Mode preference disabled',
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Account & Security',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [

                  settingItem(
                    Icons.lock_outline,
                    'Change Password',
                        () => showMessage(
                      'Change Password clicked',
                    ),
                  ),

                  const Divider(height: 1, indent: 65),

                  settingItem(
                    Icons.privacy_tip_outlined,
                    'Privacy Policy',
                        () => showMessage(
                      'Privacy Policy clicked',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'About',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [

                  settingItem(
                    Icons.info_outline,
                    'About App',
                        () => showMessage(
                      'E-Learning App Version 1.0.0',
                    ),
                  ),

                  const Divider(height: 1, indent: 65),

                  settingItem(
                    Icons.help_outline,
                    'Help & Support',
                        () => showMessage(
                      'Help & Support clicked',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Center(
              child: Text(
                'E-Learning App v1.0.0',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}