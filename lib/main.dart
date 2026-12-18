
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
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF10131A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF174D3A),
          brightness: Brightness.dark,
        ),
      ),
      home: const StudioHome(),
    );
  }
}

class StudioHome extends StatefulWidget {
  const StudioHome({super.key});

  @override
  State<StudioHome> createState() => _StudioHomeState();
}

class _StudioHomeState extends State<StudioHome> {
  String selectedFormat = 'Portrait';
  
  double get videoRatio {
    if (selectedFormat == 'Landscape') return 16 / 9;
    if (selectedFormat == 'Square') return 1;
    return 9 / 16;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EarthLight Live Studio',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF174D3A),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Production Studio',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Record, edit and create professional videos.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 25),

            const Text(
              'Choose Video Format',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              children: ['Portrait', 'Landscape', 'Square']
                  .map((format) => ChoiceChip(
                        label: Text(format),
                        selected: selectedFormat == format,
                        onSelected: (_) {
                          setState(() {
                            selectedFormat = format;
                          });
                        },
                      ))
                  .toList(),
            ),

            const SizedBox(height: 24),

            Center(
              child: Container(
                height: 240,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF202630),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Container(
                    constraints: const BoxConstraints(
                      maxWidth: 350,
                      maxHeight: 220,
                    ),
                    child: AspectRatio(
                      aspectRatio: videoRatio,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF303A45),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF4CAF80),
                            width: 2,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.video_camera_front,
                            size: 55,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: Text(
                '$selectedFormat video preview',
                style: const TextStyle(color: Colors.white70),
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Studio Tools',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            _studioButton(
              Icons.camera_alt,
              'Record Video',
            ),
            _studioButton(
              Icons.video_library,
              'Import Video',
            ),
            _studioButton(
              Icons.content_cut,
              'Edit and Trim',
            ),
            _studioButton(
              Icons.auto_awesome,
              'Effects and Filters',
            ),
            _studioButton(
              Icons.save_alt,
              'Export Video',
            ),
          ],
        ),
      ),
    );
  }

  Widget _studioButton(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: OutlinedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$label will be added in the next development stage.'),
              ),
            );
          },
          icon: Icon(icon),
          label: Text(label),
        ),
      ),
    );
  }
}

