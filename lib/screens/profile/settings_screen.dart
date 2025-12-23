import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Color(0xFF1E1E1E),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1E1E1E)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildSettingItem(
                  Icons.notifications_outlined,
                  'Notification Settings',
                  () {},
                ),
                const Divider(height: 1),
                _buildSettingItem(
                  Icons.lock_outline,
                  'Password Manager',
                  () {},
                ),
                const Divider(height: 1),
                _buildSettingItem(
                  Icons.language,
                  'Language',
                  () {},
                  trailing: 'English',
                ),
                const Divider(height: 1),
                _buildSettingItem(
                  Icons.dark_mode_outlined,
                  'Dark Mode',
                  () {},
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                    activeColor: const Color(0xFF00C9B7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    dynamic trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF00C9B7)),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF1E1E1E),
        ),
      ),
      trailing: trailing is String
          ? Text(
              trailing,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF757575),
              ),
            )
          : trailing ?? const Icon(Icons.chevron_right, color: Color(0xFF9E9E9E)),
      onTap: onTap,
    );
  }
}
