import 'package:flutter/material.dart';

class SmartScene {
  const SmartScene({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String name;
  final String description;
  final IconData icon;
  final Color color;
}
