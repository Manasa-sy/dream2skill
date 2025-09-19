// File Path: lib/providers/user_provider.dart
import 'package:flutter/material.dart';
import 'package:dream2skill_app/models/user_profile.dart';

class UserProvider extends ChangeNotifier {
  UserProfile? _user;

  UserProfile? get user => _user;

  void setUser(UserProfile user) {
    _user = user;
    notifyListeners();
  }
}
