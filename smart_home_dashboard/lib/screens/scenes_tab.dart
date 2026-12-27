import 'package:flutter/material.dart';

import '../models/smart_scene.dart';

class ScenesTab extends StatefulWidget {
  const ScenesTab({super.key});

  @override
  State<ScenesTab> createState() => _ScenesTabState();
}

class _ScenesTabState extends State<ScenesTab> {
  final scenes = const [
    SmartScene(
      name: 'Good Morning',
      description: 'Open curtains, set 22°C',
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFFFFB45A),
    ),
    SmartScene(
      name: 'Relax',
      description: 'Dim lights, play soft music',
      icon: Icons.self_improvement_rounded,
      color: Color(0xFF9B87F5),
    ),
    SmartScene(
      name: 'Leave Home',
      description: 'Switch off 8 devices',
      icon: Icons.directions_run_rounded,
      color: Color(0xFF4AA7A8),
    ),
    SmartScene(
      name: 'Movie Night',
      description: 'Close blinds, dim lights',
      icon: Icons.movie_rounded,
      color: Color(0xFFEE7D77),
    ),
  ];

  String? activeScene;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        const Text(
          'Your scenes',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1E2930),
          ),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: scenes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.05,
          ),
          itemBuilder: (context, index) {
            final scene = scenes[index];
            final active = activeScene == scene.name;
            return Material(
              color: active ? scene.color : Colors.white,
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => setState(
                  () => activeScene = active ? null : scene.name,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: active
                              ? Colors.white.withValues(alpha: 0.22)
                              : scene.color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          scene.icon,
                          color: active ? Colors.white : scene.color,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        scene.name,
                        style: TextStyle(
                          color: active
                              ? Colors.white
                              : const Color(0xFF1E2930),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        scene.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: active
                              ? Colors.white.withValues(alpha: 0.72)
                              : const Color(0xFF9AA2AB),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
