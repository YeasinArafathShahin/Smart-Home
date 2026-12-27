import 'package:flutter/material.dart';

class SmartScene {
  const SmartScene({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.accent,
    required this.scheduleHint,
  });

  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color accent;
  final String scheduleHint;
}
