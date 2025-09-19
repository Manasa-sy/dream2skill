// File Path: lib/screens/mentors/book_session_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dream2skill_app/widgets/custom_bottom_nav_bar.dart';
import 'package:dream2skill_app/models/mentor.dart';

import '../../utils/constants.dart';

class BookSessionScreen extends StatelessWidget {
  final Mentor mentor;
  const BookSessionScreen({required this.mentor, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kLightGreen,
      appBar: AppBar(
        title: Text(
          'Book a Session',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(mentor.imageUrl),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    mentor.name,
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    mentor.profession,
                    style: GoogleFonts.inter(color: kGreyTextColor),
                  ),
                  const SizedBox(height: 16),
                  _buildCalendar(),
                  const SizedBox(height: 24),
                  _buildTimeSlots(),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Confirm Video Session', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  Widget _buildCalendar() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(7, (index) {
            final date = DateTime.now().add(Duration(days: index));
            return Container(
              width: 40,
              height: 60,
              decoration: BoxDecoration(
                color: index == 2 ? kPrimaryColor : kCardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    ['S', 'M', 'T', 'W', 'T', 'F', 'S'][date.weekday - 1],
                    style: TextStyle(
                      color: index == 2 ? Colors.white : kGreyTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${date.day}',
                    style: TextStyle(
                      color: index == 2 ? Colors.white : kTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildTimeSlots() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select a Time Slot',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildTimeChip('9:00 AM', isSelected: true),
            _buildTimeChip('10:00 AM'),
            _buildTimeChip('11:00 AM'),
            _buildTimeChip('1:00 PM'),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeChip(String time, {bool isSelected = false}) {
    return Chip(
      label: Text(time),
      backgroundColor: isSelected ? kPrimaryColor : kCardColor,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : kTextColor,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isSelected ? BorderSide.none : const BorderSide(color: Color(0xFFE0E0E0)),
      ),
    );
  }
}
