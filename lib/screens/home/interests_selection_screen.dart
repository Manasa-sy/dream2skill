import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'home_screen.dart';
import '../../utils/constants.dart';
import '../../widgets/interest_card.dart';

class InterestsSelectionScreen extends StatelessWidget {
  final String? initialInterest;
  const InterestsSelectionScreen({super.key, this.initialInterest});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'What are your interests?',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose areas that excite you to personalize your journey',
              style: GoogleFonts.inter(
                fontSize: 16,
                color: kGreyTextColor,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView(
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                children: [
                  InterestCard(
                    title: 'Creative Arts',
                    icon: 'assets/images/creative_arts.jpg',
                    isSelected: initialInterest == 'Creative Arts',
                  ),
                  InterestCard(
                    title: 'Science & Tech',
                    icon: 'assets/images/science_tech.jpg',
                    isSelected: initialInterest == 'Science & Tech',
                  ),
                  InterestCard(
                    title: 'Community & Social',
                    icon: 'assets/images/community.jpg',
                    isSelected: initialInterest == 'Community & Social',
                  ),
                  InterestCard(
                    title: 'Business & Innovation',
                    icon: 'assets/images/business.jpg',
                    isSelected: initialInterest == 'Business & Innovation',
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Next: Discover My Path', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
