import 'package:flutter/material.dart';
import 'home_page.dart';
import 'library_page.dart';
import 'account_page.dart';
import 'landing_page.dart';

// **NEW**: Spotify Green accent color
const Color kSpotifyGreen = Color(0xFF1DB954);

void main() {
  runApp(const MusicApp());
}

class MusicApp extends StatelessWidget {
  const MusicApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Boombox',
      // **UPDATED**: Theme changed to white with a Spotify green accent
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: kSpotifyGreen, // Set the primary color
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
        iconTheme: IconThemeData(color: Colors.grey[800]),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        // Use the primary color for other elements like the progress bar and buttons
        colorScheme: ColorScheme.fromSeed(
          seedColor: kSpotifyGreen,
          brightness: Brightness.light,
        ),
      ),
      home: const AppEntryPoint(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AppEntryPoint extends StatefulWidget {
  const AppEntryPoint({Key? key}) : super(key: key);

  @override
  State<AppEntryPoint> createState() => _AppEntryPointState();
}

class _AppEntryPointState extends State<AppEntryPoint> {
  bool _showOnboarding = true;
  int _selectedIndex = 0;

  bool _isPlaying = true;
  double _currentSliderValue = 25.0;
  double _volumeSliderValue = 50.0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    LibraryPage(),
    AccountPage(),
  ];

  void _completeOnboarding() => setState(() => _showOnboarding = false);

  void _onItemTapped(int index, BuildContext context) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return _showOnboarding
        ? LandingPage(onComplete: _completeOnboarding)
        : buildMainAppScreen();
  }

  Widget _buildDrawer() {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            // **UPDATED**: Uses the new primary color
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
            ),
            child: const Center(
              child: Text(
                'Boombox',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ListTile(
              leading: const Icon(Icons.home_filled),
              title: const Text('Home'),
              selected: _selectedIndex == 0,
              onTap: () => _onItemTapped(0, context)),
          ListTile(
              leading: const Icon(Icons.music_note),
              title: const Text('Library'),
              selected: _selectedIndex == 1,
              onTap: () => _onItemTapped(1, context)),
          ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Account'),
              selected: _selectedIndex == 2,
              onTap: () => _onItemTapped(2, context)),
        ],
      ),
    );
  }

  Widget _buildAudioPlayer() {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 10,
      shape: const RoundedRectangleBorder(),
      child: Container(
        height: 75,
        child: Column(
          children: [
            LinearProgressIndicator(
              value: _currentSliderValue / 210,
              backgroundColor: Colors.grey[300],
              // **UPDATED**: Uses the new primary color
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
              minHeight: 3,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Image.asset('assets/fatg_cover.jpg', width: 50, height: 50, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Tried Our Best', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          Text('Drake', style: TextStyle(fontSize: 13, color: Colors.grey[700])),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Row(
                      children: [
                        IconButton(onPressed: () {}, icon: const Icon(Icons.skip_previous), iconSize: 28),
                        Container(
                          // **UPDATED**: Uses the new primary color
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 28),
                            onPressed: () => setState(() => _isPlaying = !_isPlaying),
                          ),
                        ),
                        IconButton(onPressed: () {}, icon: const Icon(Icons.skip_next), iconSize: 28),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMainAppScreen() {
    return Scaffold(
      drawer: _buildDrawer(),
      body: Column(
        children: [
          Expanded(child: _widgetOptions.elementAt(_selectedIndex)),
          _buildAudioPlayer(),
        ],
      ),
    );
  }
}