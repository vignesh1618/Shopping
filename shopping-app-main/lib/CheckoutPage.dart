import 'package:flutter/material.dart';
import 'package:shopping/shoppingPage.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  double getGrandTotal() {
    double total = 0;
    for (var item in myCart) {
      total += double.parse(item.product['price']) * item.quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),
      appBar: AppBar(title: const Text("Place Order"), backgroundColor: const Color(0xFF2874F0)),
      body: Column(
        children: [
          Expanded(
            child: myCart.isEmpty 
              ? const Center(child: Text("Your cart is empty!"))
              : ListView.builder(
                  itemCount: myCart.length,
                  itemBuilder: (context, index) {
                    final item = myCart[index];
                    final double totalIndPrice = double.parse(item.product['price']) * item.quantity;

                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: [
                            Image.asset(item.product['image'], width: 70, height: 70),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.product['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 5),
                                  Text("₹$totalIndPrice", style: const TextStyle(fontSize: 16, color: Colors.black)),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(onPressed: () => setState(() {
                                  if (item.quantity > 1) item.quantity--;
                                  else myCart.removeAt(index);
                                }), icon: const Icon(Icons.remove_circle_outline)),
                                Text("${item.quantity}", style: const TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(onPressed: () => setState(() => item.quantity++), icon: const Icon(Icons.add_circle_outline, color: Colors.green)),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
          ),
  
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Total Payable", style: TextStyle(color: Colors.grey)),
                    Text("₹${getGrandTotal()}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF9F00), padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                  child: const Text("DONE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}