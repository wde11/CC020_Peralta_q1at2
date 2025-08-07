import 'package:flutter/material.dart';

// A simple data class for our library items, similar to the one in HomePage
class MusicItem {
  final String imagePath;
  final String title;
  final String artist;

  const MusicItem({required this.imagePath, required this.title, required this.artist});
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
          title: const Text('My Library'),
          bottom: TabBar(
            indicatorColor: Theme.of(context).primaryColor,
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: Colors.grey[600],
            tabs: const [
              Tab(text: 'Playlists'),
              Tab(text: 'Albums'),
              Tab(text: 'Artists'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // Each tab now displays the same structured list
            _MusicList(listType: 'Playlist'),
            _MusicList(listType: 'Album'),
            _MusicList(listType: 'Artist'),
          ],
        ),
      ),
    );
  }
}

class _MusicList extends StatelessWidget {
  final String listType;

  const _MusicList({Key? key, required this.listType}) : super(key: key);

  // **UPDATED**: Using the same data structure and image files
  final List<MusicItem> _musicItems = const [
    MusicItem(imagePath: 'assets/pndxdrake.png', title: 'CN Tower', artist: 'PARTYNEXTDOOR & Drake'),
    MusicItem(imagePath: 'assets/pndxdrake.png', title: 'CRYING IN CHANEL', artist: 'PARTYNEXTDOOR'),
    MusicItem(imagePath: 'assets/pndxdrake.png', title: 'SOMEBODY LOVES ME', artist: 'PARTYNEXTDOOR'),
    MusicItem(imagePath: 'assets/fatg_cover.jpg', title: 'Tried Our Best', artist: 'Drake'),
    MusicItem(imagePath: 'assets/fatg_cover.jpg', title: 'What Would Pluto Do', artist: 'Drake'),
    MusicItem(imagePath: 'assets/takecare.jpg', title: 'Marvins Room', artist: 'Drake'),
    MusicItem(imagePath: 'assets/takecare.jpg', title: 'Headlines', artist: 'Drake'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // Use the length of our new data list
      itemCount: _musicItems.length,
      itemBuilder: (context, index) {
        final item = _musicItems[index];
        return ListTile(
          // **UPDATED**: The leading widget is now an Image.asset
          leading: SizedBox(
            width: 50,
            height: 50,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.asset(
                item.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.music_note, color: Colors.grey);
                },
              ),
            ),
          ),
          // **UPDATED**: Title and subtitle now come from our data list
          title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(item.artist),
          trailing: const Icon(Icons.more_vert),
          onTap: () {
            // Handle item tap
          },
        );
      },
    );
  }
}