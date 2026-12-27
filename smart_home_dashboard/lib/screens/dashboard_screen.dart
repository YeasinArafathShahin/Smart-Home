import 'package:flutter/material.dart';

import '../models/smart_device.dart';
import '../widgets/device_cards.dart';
import '../widgets/metric_tile.dart';
import 'energy_tab.dart';
import 'scenes_tab.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;
  late List<SmartDevice> devices;

  @override
  void initState() {
    super.initState();
    devices = const [
      SmartDevice(
        name: 'Living Room',
        room: 'Light',
        icon: Icons.lightbulb_outline_rounded,
        accent: Color(0xFFFFB45A),
        isOn: true,
      ),
      SmartDevice(
        name: 'Nest Thermostat',
        room: 'Temperature',
        icon: Icons.thermostat_rounded,
        accent: Color(0xFF5AAE75),
        isOn: true,
      ),
      SmartDevice(
        name: 'Bedroom',
        room: 'Light',
        icon: Icons.nightlight_round,
        accent: Color(0xFF9B87F5),
      ),
      SmartDevice(
        name: 'Smart Lock',
        room: 'Front door',
        icon: Icons.lock_outline_rounded,
        accent: Color(0xFF4AA7A8),
        isOn: true,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      _buildHome(context),
      const ScenesTab(),
      const EnergyTab(),
      const _ProfileTab(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7F7),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 72,
        title: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFDDEAE9),
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: Color(0xFF4AA7A8),
              ),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good morning',
                  style: TextStyle(
                    color: Color(0xFF9AA2AB),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Alex Johnson',
                  style: TextStyle(
                    color: Color(0xFF1E2930),
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFF7D878F),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: tabs[selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: NavigationBar(
            height: 68,
            selectedIndex: selectedIndex,
            backgroundColor: Colors.white,
            elevation: 0,
            indicatorColor: const Color(0xFFE1EFEF),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            onDestinationSelected: (index) =>
                setState(() => selectedIndex = index),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.auto_awesome_outlined),
                selectedIcon: Icon(Icons.auto_awesome),
                label: 'Scenes',
              ),
              NavigationDestination(
                icon: Icon(Icons.bolt_outlined),
                selectedIcon: Icon(Icons.bolt_rounded),
                label: 'Energy',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHome(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        const Row(
          children: [
            Expanded(
              child: MetricTile(
                icon: Icons.thermostat_rounded,
                label: 'Temperature',
                value: '22°C',
                color: Color(0xFFFFA94D),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: MetricTile(
                icon: Icons.water_drop_outlined,
                label: 'Humidity',
                value: '45%',
                color: Color(0xFF5CA7D8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'My Devices',
              style: TextStyle(
                color: Color(0xFF1E2930),
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'View All',
                style: TextStyle(
                  color: Color(0xFF4AA7A8),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: devices.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.18,
          ),
          itemBuilder: (context, index) {
            final device = devices[index];
            return DeviceCard(
              device: device,
              onToggle: (value) {
                setState(() {
                  devices[index] = device.copyWith(isOn: value);
                });
              },
            );
          },
        ),
      ],
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xFFDDEAE9),
                child: Icon(
                  Icons.person_rounded,
                  color: Color(0xFF4AA7A8),
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Alex Johnson',
                      style: TextStyle(
                        color: Color(0xFF1E2930),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'alex@example.com',
                      style: TextStyle(
                        color: Color(0xFF9AA2AB),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: Color(0xFF9AA2AB)),
            ],
          ),
        ),
      ],
    );
  }
}
