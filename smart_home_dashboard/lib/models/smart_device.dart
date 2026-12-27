enum DeviceType { light, ac, fan }

enum AcMode { cool, dry, eco }

class SmartDevice {
  SmartDevice({
    required this.id,
    required this.name,
    required this.room,
    required this.type,
    required this.isOn,
    this.brightness = 0.75,
    this.targetTemp = 23.0,
    this.acMode = AcMode.cool,
    this.fanSpeed = 2,
    required this.watts,
  });

  final String id;
  final String name;
  final String room;
  final DeviceType type;
  bool isOn;
  double brightness; // 0.0 to 1.0
  double targetTemp; // Celsius
  AcMode acMode;
  int fanSpeed; // 1 to 4
  final int watts;

  int get activeWatts {
    if (!isOn) return 0;
    return switch (type) {
      DeviceType.light => (watts * brightness).round(),
      DeviceType.fan => (watts * (fanSpeed / 4)).round(),
      DeviceType.ac => acMode == AcMode.eco ? (watts * 0.7).round() : watts,
    };
  }
}
