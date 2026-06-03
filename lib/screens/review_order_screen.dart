import 'package:flutter/material.dart';
import 'success_screen.dart';

class ReviewOrderScreen extends StatelessWidget {
  final Map<String, String> product;
  const ReviewOrderScreen({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rivew Order', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFC69C6D), borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(product['image']!, width: 60, height: 60, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product['name']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const Text('with oat milk', style: TextStyle(color: Colors.black54, fontSize: 12)),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.remove_circle_outline, size: 18),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('3')),
                  const Icon(Icons.add_circle_outline, size: 18),
                ],
              ),
            ),
            const SizedBox(height: 40),
            _buildInfoRow('Minuman :', product['name']!),
            _buildInfoRow('harga pesanan :', 'Rp ${product['price']}'),
            _buildInfoRow('jumlah :', '3'),
            const Divider(color: Colors.black54, thickness: 1, height: 30),
            _buildInfoRow('total :', 'Rp 60.000', isBold: true),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4E3629),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SuccessScreen())),
              child: const Text('Place Order', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 16, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontSize: 16, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}