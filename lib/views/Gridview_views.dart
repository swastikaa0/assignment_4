import 'package:flutter/material.dart';


class GridviewViews extends StatelessWidget {
  const GridviewViews({super.key});

  final List<Map<String, String>> _items = const [
    {
      'name': "Annapurna",
      'image': 'assets/images/annapurna.jpg',
      
    },
    {'name': "Bhaktapur", 'image': 'assets/images/bhaktapur.jpg'},
    {'name': "Boudha", 'image': 'assets/images/boudha.jpg'},
    {'name': "Pasupatinath", 'image': 'assets/images/pashupatinath.jpg'},
    {'name': "Peace Temple", 'image': 'assets/images/peacetemple.jpg'},
    {'name': "Pokhara", 'image': 'assets/images/pokhara.jpg'},
    {'name': "Poon Hill", 'image': 'assets/images/poon-hill.jpg'},
    {'name': "sarangot", 'image': 'assets/images/sarangkot.jpg'},
    {'name': "Swayambunath", 'image': 'assets/images/swayambhunath.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Grid View',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: _items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) {
            final item = _items[index];
            return _buildCard(item['name']!, item['image']!);
          },
        ),
      ),
    );
  }

  Widget _buildCard(String name, String imagePath) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Image.asset(
              imagePath,
              width: 65,
              height: 65,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
