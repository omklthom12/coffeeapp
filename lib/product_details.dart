import 'package:flutter/material.dart';

class ProductDetails extends StatelessWidget {
  final String name;
  final String price;
  final IconData icon;

  const ProductDetails({
    super.key,
    required this.name,
    required this.price,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name), backgroundColor: Colors.brown),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: name,
              child: Icon(icon, size: 150, color: Colors.brown),
            ),
            const SizedBox(height: 30),
            Text(
              name,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "السعر: $price",
              style: const TextStyle(fontSize: 24, color: Colors.green),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: const Text(
                "هذا وصف تفصيلي للمنتج. القهوة لدينا مصنوعة من أجود أنواع البن لتناسب ذوقك الرفيع.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("عودة للقائمة", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}