import 'package:flutter/material.dart';

void main() {
  runApp(const EarthLightApp());
}

class EarthLightApp extends StatelessWidget {
  const EarthLightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EarthLight Live Studio',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF174D3A),
        ),
        useMaterial3: true,
      ),
      home: const StudioHome(),
    );
  }
}

class StudioHome extends StatelessWidget {
  const StudioHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EarthLight Live Studio'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.video_camera_front,
                size: 80,
                color: Color(0xFF174D3A),
              ),
              const SizedBox(height: 20),
              const Text(
                'The Production Studio in Your Pocket',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Record, edit and produce your videos.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.video_library),
                label: const Text('Open Video Studio'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
