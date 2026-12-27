import 'package:flutter/material.dart';

class SmartDevice {
  const SmartDevice({
    required this.name,
    required this.room,
    required this.icon,
    required this.accent,
    this.isOn = false,
  });

  final String name;
  final String room;
  final IconData icon;
  final Color accent;
  final bool isOn;

  SmartDevice copyWith({bool? isOn}) {
    return SmartDevice(
      name: name,
      room: room,
      icon: icon,
      accent: accent,
      isOn: isOn ?? this.isOn,
    );
  }
}
