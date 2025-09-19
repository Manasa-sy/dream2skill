// File Path: lib/widgets/custom_bottom_nav_bar.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:dream2skill_app/screens/home/home_screen.dart';
import 'package:dream2skill_app/screens/explore/skill_tree_screen.dart';
import 'package:dream2skill_app/screens/mentors/find_mentor_screen.dart';
import 'package:dream2skill_app/screens/profile/profile_screen.dart';

import '../utils/constants.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  const CustomBottomNavBar({this.selectedIndex = 0, super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.house),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.rocket),
          label: 'Explore',
        ),
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.userGroup),
          label: 'Mentors',
        ),
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.bell),
          label: 'Notifications',
        ),
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.user),
          label: 'Profile',
        ),
      ],
      currentIndex: selectedIndex,
      selectedItemColor: kPrimaryColor,
      unselectedItemColor: kGreyTextColor,
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const HomeScreen()));
            break;
          case 1:
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const SkillTreeScreen()));
            break;
          case 2:
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const FindMentorScreen()));
            break;
          case 3:
            // Placeholder for notifications screen
            break;
          case 4:
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const ProfileScreen()));
            break;
        }
      },
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      backgroundColor: Colors.white,
      elevation: 8,
    );
  }
}
