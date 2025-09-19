// File Path: lib/screens/explore/recommended_paths_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/constants.dart';
import '../../widgets/custom_bottom_nav_bar.dart';

class RecommendedPathsScreen extends StatefulWidget {
  const RecommendedPathsScreen({super.key});

  @override
  _RecommendedPathsScreenState createState() => _RecommendedPathsScreenState();
}

class _RecommendedPathsScreenState extends State<RecommendedPathsScreen> {
  int _selectedIndex = 0;

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Recommended Paths',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const CircleAvatar(
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),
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
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _onTabSelected(0),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: _selectedIndex == 0 ? kPrimaryColor : Colors.transparent,
                        foregroundColor: _selectedIndex == 0 ? Colors.white : kPrimaryColor,
                        side: BorderSide(color: _selectedIndex == 0 ? kPrimaryColor : kGreyTextColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text('Careers'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _onTabSelected(1),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: _selectedIndex == 1 ? kPrimaryColor : Colors.transparent,
                        foregroundColor: _selectedIndex == 1 ? Colors.white : kPrimaryColor,
                        side: BorderSide(color: _selectedIndex == 1 ? kPrimaryColor : kGreyTextColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text('Skilling Programs'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (_selectedIndex == 0) ...[
                // Careers Tab
                _buildCareerCard('Karkana Skill', 'Bengaluru', 'Red odtim'),
                _buildCareerCard('Certificate in Digital Illustration', 'Bengaluru', 'Start Date: Oct 2024'),
                _buildCareerCard('Short-Term Course in 3D Modeling', 'Govoment ITI, Mysore', 'Start Date: Nov 2024'),
              ] else ...[
                // Skilling Programs Tab (using the same card for demonstration)
                _buildSkillingProgramCard('Karkana Skill', 'Bengaluru', 'Red odtim'),
                _buildSkillingProgramCard('Certificate in Digital Illustration', 'Bengaluru', 'Start Date: Oct 2024'),
                _buildSkillingProgramCard('Short-Term Course in 3D Modeling', 'Govoment ITI, Mysore', 'Start Date: Nov 2024'),
              ]
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  Widget _buildCareerCard(String title, String location, String info) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.work_outline, color: kPrimaryColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: kTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: kGreyTextColor,
                    ),
                  ),
                  Text(
                    info,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: kGreyTextColor,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.favorite_border, color: kGreyTextColor),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillingProgramCard(String title, String location, String info) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.school_outlined, color: kPrimaryColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: kTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: kGreyTextColor,
                    ),
                  ),
                  Text(
                    info,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: kGreyTextColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 40,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Enroll Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
