import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'URLPaster';
  static const String appVersion = '1.0.0';

  static const Duration animationDuration = Duration(milliseconds: 300);

  static const List<String> defaultGroups = [
    'Work',
    'Personal',
    'Research',
    'Entertainment',
  ];
}

class AppColors {
  static const primaryColor = Color(0xFF2563EB);
  static const secondaryColor = Color(0xFF64748B);
  static const accentColor = Color(0xFF8B5CF6);
  static const backgroundColor = Color(0xFFF8FAFC);
  static const cardColor = Color(0xFFFFFFFF);
}

class AppStrings {
  static const appTitle = 'LinkLoom';
  static const addLink = 'Add Link';
  static const createGroup = 'Create Group';
  static const noLinks = 'No links saved yet!';
  static const tapToAdd = 'Tap + to add a link';
}
