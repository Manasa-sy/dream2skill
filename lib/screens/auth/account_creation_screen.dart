import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../quiz/quiz_screen.dart';
import '../../utils/constants.dart';

class AccountCreationScreen extends StatelessWidget {
  const AccountCreationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Account Creation',
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: kTextColor,
                ),
              ),
              const SizedBox(height: 24),
              _buildTextField(hintText: 'Full Name', icon: Icons.person_outline),
              const SizedBox(height: 16),
              _buildTextField(hintText: 'Date of Birth', icon: Icons.calendar_today_outlined),
              const SizedBox(height: 16),
              _buildTextField(hintText: 'Email Address', icon: Icons.mail_outline),
              const SizedBox(height: 16),
              _buildTextField(hintText: 'Password', icon: Icons.lock_outline),
              const SizedBox(height: 16),
              _buildTextField(hintText: 'Phone Number', icon: Icons.phone_android_outlined),
              const SizedBox(height: 24),
              Row(
                children: [
                  Checkbox(
                    value: true,
                    onChanged: (bool? value) {},
                    activeColor: kPrimaryColor,
                  ),
                  const Text('I agree to the terms and conditions', style: TextStyle(fontSize: 14)),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Correct navigation to the QuizScreen
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => const QuizScreen()),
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
                  child: const Text("Let's Get Started!", style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required String hintText, required IconData icon}) {
    return TextField(
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon, color: kGreyTextColor),
        filled: true,
        fillColor: kCardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
