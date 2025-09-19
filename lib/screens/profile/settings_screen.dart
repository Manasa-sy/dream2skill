// File Path: lib/screens/profile/settings_screen.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:dream2skill_app/widgets/custom_bottom_nav_bar.dart';
import 'package:dream2skill_app/utils/constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Settings',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Account Settings'),
              const SizedBox(height: 16),
              _buildSettingCard(
                icon: Icons.bookmark_border,
                title: 'Saved Items',
                onTap: () {},
              ),
              const SizedBox(height: 24),
              _buildSectionTitle('App Preferences'),
              const SizedBox(height: 16),
              _buildSettingCard(
                icon: Icons.notifications_none,
                title: 'Notification Preferences',
                onTap: () {},
              ),
              const SizedBox(height: 16),
              _buildSettingCard(
                icon: Icons.lock_outline,
                title: 'Change Password',
                onTap: () {},
              ),
              const SizedBox(height: 24),
              _buildSectionTitle('Connected Accounts'),
              const SizedBox(height: 16),
              _buildSettingCard(
                icon: FontAwesomeIcons.linkedinIn,
                title: 'LinkedIn',
                onTap: () {},
              ),
              const SizedBox(height: 16),
              _buildSettingCard(
                icon: Icons.language,
                title: 'Language: English',
                onTap: () {},
              ),
              const SizedBox(height: 24),
              _buildSectionTitle('About Dream2Skill'),
              const SizedBox(height: 16),
              _buildSettingCard(
                icon: Icons.description_outlined,
                title: 'Terms of Service',
                onTap: () {},
              ),
              const SizedBox(height: 16),
              _buildSettingCard(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSettingCard({required IconData icon, required String title, required VoidCallback onTap}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(icon, color: kPrimaryColor),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
