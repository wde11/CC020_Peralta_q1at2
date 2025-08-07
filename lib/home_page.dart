import 'package:flutter/material.dart';

// A simple data class for our grid items
class GridItem {
  final String imagePath;
  final String title;

  const GridItem({required this.imagePath, required this.title});
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  // **UPDATED**: Corrected the file paths to include 'assets/'
  final List<GridItem> _gridItems = const [
    GridItem(imagePath: 'assets/pndxdrake.png', title: 'CN Tower'),
    GridItem(imagePath: 'assets/pndxdrake.png', title: 'CRYING IN CHANEL'),
    GridItem(imagePath: 'assets/pndxdrake.png', title: 'SOMEBODY LOVES ME'),
    GridItem(imagePath: 'assets/fatg_cover.jpg', title: 'Tried Our Best'), // <-- Fixed path
    GridItem(imagePath: 'assets/fatg_cover.jpg', title: 'What Would Pluto Do'), // <-- Fixed path
    GridItem(imagePath: 'assets/fatg_cover.jpg', title: 'Bahamas Promises'), // <-- Fixed path
    GridItem(imagePath: 'assets/takecare.jpg', title: 'Over My Dead Body'),
    GridItem(imagePath: 'assets/takecare.jpg', title: 'Headlines'),
    GridItem(imagePath: 'assets/takecare.jpg', title: 'Marvins Room'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Handle search action
            },
          ),
        ],
      ),
      // This Padding widget provides space around the entire grid.
      body: Padding(
        padding: const EdgeInsets.all(50.0),
        child: GridView.builder(
          itemCount: _gridItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final item = _gridItems[index];
            return Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  // Handle tap on grid item
                },
                child: GridTile(
                  footer: GridTileBar(
                    backgroundColor: Colors.black45,
                    title: Text(
                      item.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  child: Image.asset(
                    item.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(child: Icon(Icons.broken_image, color: Colors.grey));
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}