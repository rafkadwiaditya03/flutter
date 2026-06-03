import 'package:flutter/material.dart';
import 'detail_screen.dart';
import 'Home_screen.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({Key? key}) : super(key: key);
  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  int _selectedIndex = 0;
  final List<Map<String, String>> products = [
    {'name': 'mactha', 'price': '20.000', 'image': 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?w=400'},
    {'name': 'stawbery cake', 'price': '95.000', 'image': 'https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=400'},
    {'name': 'coklat', 'price': '25.000', 'image': 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=400'},
    {'name': 'ice kopi', 'price': '15.000', 'image': 'https://images.unsplash.com/photo-1517701604599-bb29b565090c?w=400'},
    {'name': 'cake pudding', 'price': '110.000', 'image': 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=400'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Welcome', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      Text('Silahkan pilih', style: TextStyle(fontSize: 16, color: Colors.black54)),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen())),
                  )
                ],
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'search',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: const Color(0xFFEAD6B8),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFFEAD6B8), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.shopping_bag_outlined, color: Colors.black),
                  )
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 0.65,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final p = products[index];
                    return GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(product: p))),
                      child: Container(
                        decoration: BoxDecoration(color: const Color(0xFFEAD6B8), borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.all(6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(p['image']!, fit: BoxFit.cover, width: double.infinity),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(p['name']!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold), maxLines: 1),
                            Text('${p['price']}', style: const TextStyle(fontSize: 10, color: Colors.black87)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: const [
                                Icon(Icons.remove_circle_outline, size: 14),
                                SizedBox(width: 4),
                                Icon(Icons.add_circle_outline, size: 14),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFC69C6D),
        selectedItemColor: const Color(0xFF8B5A16),
        unselectedItemColor: Colors.black54,
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
}