import 'package:flutter/material.dart';
import 'product_details.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});


  final List<Map<String, dynamic>> products = const [
    {'name': 'إسبريسو', 'price': '10\$', 'icon': Icons.coffee_maker},
    {'name': 'لاتيه', 'price': '15\$', 'icon': Icons.local_cafe},
    {'name': 'كابتشينو', 'price': '14\$', 'icon': Icons.coffee},
    {'name': 'موكا بارد', 'price': '18\$', 'icon': Icons.ac_unit},
    {'name': 'شاي أخضر', 'price': '8\$', 'icon': Icons.emoji_food_beverage},
    {'name': 'كيكة شوكولاتة', 'price': '12\$', 'icon': Icons.cake},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عنصرين في كل صف
          childAspectRatio: 0.8, // نسبة الطول للعرض
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              // الانتقال لصفحة التفاصيل وتمرير البيانات
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetails(
                    name: products[index]['name'],
                    price: products[index]['price'],
                    icon: products[index]['icon'],
                  ),
                ),
              );
            },
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(products[index]['icon'], size: 60, color: Colors.brown),
                  const SizedBox(height: 10),
                  Text(
                    products[index]['name'],
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    products[index]['price'],
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}