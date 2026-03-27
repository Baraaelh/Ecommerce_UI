import 'package:ecommerce_ui/cart_data.dart';
import 'package:ecommerce_ui/home_page.dart';
import 'package:ecommerce_ui/profile_screen.dart';
import 'package:flutter/material.dart';

class ItemDetails extends StatefulWidget {
  final Map<String, dynamic> data;

  const ItemDetails({super.key, required this.data});

  @override
  State<ItemDetails> createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            // ================= APPBAR =================

      appBar: AppBar(
        backgroundColor: Colors.orange,
        iconTheme: const IconThemeData(color: Colors.black,),
        title: const Text(
          "Product Details",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      // ================= NAVBAR =================
      // bottomNavigationBar: Container(
      //   margin: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
      //   decoration: BoxDecoration(
      //     color: Colors.white,
      //     borderRadius: BorderRadius.circular(30),
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.grey.withOpacity(0.5),
      //         spreadRadius: 2,
      //         blurRadius: 5,
      //         offset: const Offset(0, 3),
      //       ),
      //     ],
      //   ),
      //   child: ClipRRect(
      //     borderRadius: BorderRadius.circular(30),
      //     child: BottomNavigationBar(
      //       currentIndex: currentIndex,
      //       onTap: (index) {
      //         setState(() {
      //           currentIndex = index;
      //         });

      //         if (index == 0) {
      //           Navigator.pushReplacement(
      //             context,
      //             MaterialPageRoute(builder: (_) => const Homepage()),
      //           );
      //         } else if (index == 2) {
      //           Navigator.pushReplacement(
      //             context,
      //             MaterialPageRoute(builder: (_) => const ProfileScreen()),
      //           );
      //         }
      //       },
      //       type: BottomNavigationBarType.fixed,
      //       backgroundColor: Colors.white,
      //       elevation: 0,
      //       selectedItemColor: Colors.orange,
      //       unselectedItemColor: Colors.grey,
      //       items: const [
      //         BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      //         BottomNavigationBarItem(
      //           icon: Icon(Icons.shopping_cart),
      //           label: "Cart",
      //         ),
      //         BottomNavigationBarItem(
      //           icon: Icon(Icons.person),
      //           label: "Profile",
      //         ),
      //       ],
      //     ),
      //   ),
      // ),

    

      // ================= BODY =================
      body: ListView(
        children: [
          // صورة المنتج
          Image.asset(widget.data['image'], height: 350, fit: BoxFit.cover),

          const SizedBox(height: 20),

          // الاسم
          Text(
            widget.data['name'],
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // الوصف
          Text(
            widget.data['description'],
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),

          const SizedBox(height: 20),

          // السعر
          Text(
            widget.data['price'],
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          // الألوان
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Color: "),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // المقاسات
          const Text("Size: 20   30   40   50", textAlign: TextAlign.center),

          const SizedBox(height: 30),

          // زر الشراء
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 80),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                CartData.cartItems.add(widget.data);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Added to cart"),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              child: const Text("Buy Now"),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
