// File Path: lib/screens/mentors/find_mentor_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dream2skill_app/widgets/custom_bottom_nav_bar.dart';
import 'package:dream2skill_app/models/mentor.dart';
import 'package:dream2skill_app/widgets/mentor_card.dart';
import '../../utils/constants.dart';

class FindMentorScreen extends StatefulWidget {
  const FindMentorScreen({super.key});

  @override
  _FindMentorScreenState createState() => _FindMentorScreenState();
}

class _FindMentorScreenState extends State<FindMentorScreen> {
  final List<Mentor> _mentors = [
    Mentor(
      name: 'Priya Sharma',
      profession: 'Software Engineer',
      location: 'Bengaluru',
      rating: 4.8,
      field: 'AI/ML',
      imageUrl: 'assets/images/mentor1.jpg',
    ),
    Mentor(
      name: 'Arjun Singh',
      profession: 'Creative Writer',
      location: 'Bengaluru',
      rating: 4.5,
      field: 'Storytelling',
      imageUrl: 'assets/images/mentor2.jpg',
    ),
    Mentor(
      name: 'Sonia Desai',
      profession: 'Product Manager',
      location: 'Mumbai',
      rating: 4.9,
      field: 'Leadership',
      imageUrl: 'assets/images/mentor3.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Find a Mentor',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: _mentors.length,
                itemBuilder: (context, index) {
                  return MentorCard(mentor: _mentors[index]);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        selectedIndex: 2,
      ),
    );
  }
}
