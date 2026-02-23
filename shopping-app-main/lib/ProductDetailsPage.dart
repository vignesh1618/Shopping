import 'package:flutter/material.dart';
import 'package:shopping/shoppingPage.dart';
import 'package:shopping/CheckoutPage.dart';

class ProductDetailsPage extends StatelessWidget {
  final Map<String, dynamic> product;
  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 1),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: Image.asset(product['image'], height: 250, fit: BoxFit.contain)),
                  const SizedBox(height: 20),
                  Text(product['name'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("₹${product['price']}", style: const TextStyle(fontSize: 24, color: Colors.green, fontWeight: FontWeight.bold)),
                  const Divider(height: 40),
                  const Text("Specifications", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  _specRow("Fabric", product['fabric'] ?? "N/A"),
                  _specRow("Origin", product['origin'] ?? "N/A"),
                  const SizedBox(height: 20),
                  const Text("About this item", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ... (product['about'] as List).map((point) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text("• $point", style: const TextStyle(fontSize: 15, color: Colors.black87)),
                  )).toList(),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)]),
            child: ElevatedButton(
              onPressed: () {
                int index = myCart.indexWhere((item) => item.product['name'] == product['name']);
                if (index == -1) {
                  myCart.add(CartItem(product: product));
                }
                Navigator.push(context, MaterialPageRoute(builder: (context) => const CheckoutPage()));
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFB641B), minimumSize: const Size(double.infinity, 50)),
              child: const Text("BUY NOW", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          )
        ],
      ),
    );
  }

  Widget _specRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [SizedBox(width: 100, child: Text(label, style: const TextStyle(color: Colors.grey))), Text(value)]),
    );
  }
}

