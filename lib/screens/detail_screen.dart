import 'package:flutter/material.dart';
import 'review_order_screen.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, String> product;
  const DetailScreen({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(product['image']!, fit: BoxFit.cover, width: double.infinity),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(product['name']!, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                    const Icon(Icons.star, color: Colors.black),
                  ],
                ),
                Text('Rp ${product['price']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                const Text('with oat milk', style: TextStyle(color: Colors.black54)),
                const SizedBox(height: 20),
                const Text('size', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Row(
                  children: ['S', 'M', 'L'].map((size) {
                    return Container(
                      margin: const EdgeInsets.only(right: 15),
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
                      decoration: BoxDecoration(
                        color: size == 'M' ? const Color(0xFF8B5A16) : const Color(0xFFC69C6D),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        size, 
                        style: TextStyle(
                          color: size == 'M' ? Colors.white : Colors.black, 
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 35),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4E3629),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReviewOrderScreen(product: product))),
                  child: const Text('Place Order', style: TextStyle(color: Colors.white, fontSize: 18)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}