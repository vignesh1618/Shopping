import 'package:flutter/material.dart';
import 'package:shopping/CheckoutPage.dart';
import 'package:shopping/ProductDetailsPage.dart';

class CartItem {
  final Map<String, dynamic> product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

List<CartItem> myCart = [];

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ShoppingPage(),
  ));
}

class ShoppingPage extends StatefulWidget {
  const ShoppingPage({super.key});

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  final List<Map<String, dynamic>> allProducts = [
    {
      "name": "Running Shoes",
      "price": "2499",
      "image": "assets/images/shoes.png",
      "fabric": "Mesh & Synthetic",
      "care": "Machine Wash",
      "origin": "Imported",
      "closure": "Lace Up",
      "about": ["HOODED DESIGN - Classic fleece styling.", "BREATHABLE MESH.", "DURABLE GRIP."]
    },
    {
      "name": "Luxury Watch",
      "price": "4999",
      "image": "assets/images/watch.png",
      "fabric": "Stainless Steel",
      "care": "Wipe with Cloth",
      "origin": "Japan",
      "closure": "Deployment Clasp",
      "about": ["WATER RESISTANT.", "SCRATCH PROOF.", "PREMIUM FINISH."]
    },
    {
      "name": "Leather Bag",
      "price": "1850",
      "image": "assets/images/bag.png",
      "fabric": "Genuine Leather",
      "care": "Leather Cleaner",
      "origin": "India",
      "closure": "Zipper",
      "about": ["SPACIOUS compartments.", "GENUINE LEATHER.", "ERGONOMIC STRAP."]
    },
    {
      "name": "Sun Glasses",
      "price": "799",
      "image": "assets/images/glass.png",
      "fabric": "Polycarbonate",
      "care": "Microfiber Cloth",
      "origin": "Italy",
      "closure": "Foldable",
      "about": ["UV PROTECTION.", "LIGHTWEIGHT FRAME.", "STYLISH DESIGN."]
    },
    {
      "name": "Cotton T-Shirt",
      "price": "599",
      "image": "assets/images/shirt.png",
      "fabric": "100% Cotton",
      "care": "Machine Wash Cold",
      "origin": "India",
      "closure": "Pull On",
      "about": ["SOFT FABRIC.", "REGULAR FIT.", "VIBRANT COLORS."]
    },
    {
      "name": "Bluetooth Earbuds",
      "price": "1299",
      "image": "assets/images/buds.png",
      "fabric": "Hard Plastic",
      "care": "Dry Cloth Wipe",
      "origin": "China",
      "closure": "Magnetic Case",
      "about": ["NOISE CANCELING.", "LONG BATTERY.", "FAST CHARGING."]
    },
    {
      "name": "Smart Phone",
      "price": "15999",
      "image": "assets/images/phone.png",
      "fabric": "Glass & Aluminum",
      "care": "Screen Protector",
      "origin": "South Korea",
      "closure": "Biometric Lock",
      "about": ["108MP CAMERA.", "AMOLED DISPLAY.", "FAST PROCESSOR."]
    },
    {
      "name": "Gaming Mouse",
      "price": "950",
      "image": "assets/images/mouse.png",
      "fabric": "ABS Plastic",
      "care": "Air Dusting",
      "origin": "Taiwan",
      "closure": "USB Wired",
      "about": ["RGB LIGHTING.", "ADJUSTABLE DPI.", "ERGONOMIC DESIGN."]
    },
    {
      "name": "Gaming Laptop",
      "price": "65000",
      "image": "assets/images/laptop.jpeg",
      "fabric": "Metal & Plastic",
      "care": "Use Cleaning Kit",
      "origin": "USA",
      "closure": "Lid",
      "about": ["RTX 3050 Graphics.", "16GB RAM / 512GB SSD.", "RGB Backlit Keyboard."]
    },
    {
      "name": "DSLR Camera",
      "price": "42000",
      "image": "assets/images/camera.jpeg",
      "fabric": "Magnesium Alloy",
      "care": "Dry Cabinet Storage",
      "origin": "Japan",
      "closure": "Lens Cap",
      "about": ["24.2 MP Sensor.", "4K Video Recording.", "Vari-angle Touchscreen."]
    },
    {
      "name": "Smart Smartwatch",
      "price": "3499",
      "image": "assets/images/smartwatch.jpeg",
      "fabric": "Silicone Strap",
      "care": "Water Rinse",
      "origin": "China",
      "closure": "Buckle",
      "about": ["Heart Rate Monitor.", "Blood Oxygen Tracking.", "7-Day Battery Life."]
    },
    {
      "name": "Wireless Headphone",
      "price": "2999",
      "image": "assets/images/headphones.jpeg",
      "fabric": "Synthetic Leather",
      "care": "Wipe with Damp Cloth",
      "origin": "Vietnam",
      "closure": "Over-Ear",
      "about": ["Deep Bass Audio.", "Active Noise Cancellation.", "Soft Ear Cushions."]
    },
    {
      "name": "Power Bank",
      "price": "1499",
      "image": "assets/images/powerbank.jpeg",
      "fabric": "Aluminium Shell",
      "care": "Avoid High Temp",
      "origin": "India",
      "closure": "USB Port",
      "about": ["20000mAh Capacity.", "Fast Charging 2.0.", "Dual Output Ports."]
    },
    {
      "name": "Bluetooth Speaker",
      "price": "2199",
      "image": "assets/images/speaker.jpeg",
      "fabric": "Rubberized Mesh",
      "care": "Dust Regularly",
      "origin": "USA",
      "closure": "Button Control",
      "about": ["IPX7 Water Proof.", "360 Surround Sound.", "12-Hour Playtime."]
    },
  ];

  List<Map<String, dynamic>> displayedProducts = [];

  @override
  void initState() {
    super.initState();
    displayedProducts = allProducts;
  }

  void filterSearch(String query) {
    setState(() {
      displayedProducts = allProducts
          .where((p) => p['name']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2874F0),
        title: const Text("Flipkart",
            style: TextStyle(
                color: Colors.white,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold)),
        elevation: 0,
        actions: [ 
          IconButton(
            icon: const Icon(Icons.menu, size: 30, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CheckoutPage()),
              );
            },
          ),
        ]
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: filterSearch,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "Search for products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemCount: displayedProducts.length,
              itemBuilder: (context, index) =>
                  ProductCard(product: displayedProducts[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ProductDetailsPage(product: product))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    child: Image.asset(product['image'],
                        fit: BoxFit.contain,
                        // Error handling if image is missing
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.image, color: Colors.grey)))),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product['name'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 4),
                  Text("₹${product['price']}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}