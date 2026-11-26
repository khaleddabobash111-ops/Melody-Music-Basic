import 'package:flutter/material.dart';

void main() {
  runApp(const MelodyMusicApp());
}

class MelodyMusicApp extends StatelessWidget {
  const MelodyMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Melody Music',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101014),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9BCB55),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  bool isPlaying = false;

  final songs = const [
    ('Midnight Drive', 'Melody Artist', Icons.nightlight_round),
    ('Golden Hour', 'Melody Artist', Icons.wb_sunny_outlined),
    ('Quiet Places', 'Melody Artist', Icons.spa_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final song = songs[selectedIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MELODY MUSIC',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.4),
        ),
        centerTitle: false,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.equalizer_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your music.',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'A simple place for your favorite sounds.',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.65)),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF34452B), Color(0xFF1B2520)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('NOW PLAYING',
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 2,
                          color: Colors.white70,
                        )),
                    const SizedBox(height: 18),
                    Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        color: const Color(0xFF9BCB55).withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(song.$3,
                          size: 76, color: const Color(0xFFB9E47A)),
                    ),
                    const SizedBox(height: 18),
                    Text(song.$1,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(song.$2,
                        style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        const Text('0:00',
                            style: TextStyle(color: Colors.white70)),
                        const Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: LinearProgressIndicator(
                              value: 0.0,
                              minHeight: 4,
                              backgroundColor: Colors.white24,
                              color: Color(0xFFB9E47A),
                            ),
                          ),
                        ),
                        const Text('0:00',
                            style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: IconButton.filled(
                        onPressed: () {
                          setState(() => isPlaying = !isPlaying);
                        },
                        iconSize: 30,
                        icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                      ),
                    ),
                    if (isPlaying)
                      const Center(
                        child: Text(
                          'Demo mode — no audio file is connected.',
                          style: TextStyle(fontSize: 11, color: Colors.white70),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              const Text('PLAYLIST',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      fontSize: 12)),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.separated(
                  itemCount: songs.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = songs[index];
                    final selected = selectedIndex == index;
                    return ListTile(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      tileColor: selected
                          ? const Color(0xFF293321)
                          : const Color(0xFF1B1B22),
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFF34452B),
                        child: Icon(item.$3, color: const Color(0xFFB9E47A)),
                      ),
                      title: Text(item.$1),
                      subtitle: Text(item.$2),
                      trailing: Icon(
                        selected ? Icons.graphic_eq : Icons.play_arrow_rounded,
                        color: const Color(0xFFB9E47A),
                      ),
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                          isPlaying = false;
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
