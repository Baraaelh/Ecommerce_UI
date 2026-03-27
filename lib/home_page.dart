import 'package:ecommerce_ui/cart_screen.dart';
import 'package:ecommerce_ui/detelise.dart';
import 'package:ecommerce_ui/profile_screen.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int currentIndex = 0;

  List pages = [
    const HomepageContent(),
    const CartScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 0,
            selectedItemColor: Colors.orange,
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: "Cart",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
      body: pages[currentIndex],
    );
  }
}

// ================= HOME CONTENT =================

class HomepageContent extends StatelessWidget {
  const HomepageContent({super.key});

  @override
  Widget build(BuildContext context) {
    List categories = [
      {"name": "Laptop", "icon": Icons.shopping_cart},
      {"name": "Clothes", "icon": Icons.favorite},
      {"name": "Shoes", "icon": Icons.shuffle_sharp},
      {"name": "Accessories", "icon": Icons.person},
      {"name": "Gadgets", "icon": Icons.person},
      {"name": "Home", "icon": Icons.person},
    ];

    List products = [
      {
        "name": "cloc",
        "description": "description of the product",
        "price": "\$200",
        "image": "assets/images/images1.jfif",
      },
      {
        "name": "Rolex watchk",
        "description": "description of the product",
        "price": "\$350",
        "image": "assets/images/images2.jfif",
      },
      {
        "name": "Laptop",
        "description": "description of the product",
        "price": "\$150",
        "image": "assets/images/labtop.avif",
      },
      {
        "name": "Headphones",
        "description": "description of the product",
        "price": "\$1200",
        "image": "assets/images/TAS.webp",
      },
      {
        "name": "Headphones",
        "description": "description of the product",
        "price": "\$400",
        "image": "assets/images/TAS.webp",
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          // SEARCH
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: "Search...",
                    border: InputBorder.none,
                    fillColor: Colors.grey[200],
                    filled: true,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.menu, size: 40.0),
            ],
          ),

          const SizedBox(height: 20),

          // CATEGORIES
          const Text(
            "Categories",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 10),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(100),
                        ),
                        padding: const EdgeInsets.all(15),
                        child: Icon(categories[index]["icon"], size: 40),
                      ),
                      Text(
                        categories[index]["name"],
                        style: TextStyle(
                          color: Colors.grey[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // BEST SELLING
          const Text(
            "Best Selling",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          GridView.builder(
            itemCount: products.length,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 280,
            ),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ItemDetails(data: products[index]),
                    ),
                  );
                },
                child: Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        width: double.infinity,
                        color: Colors.white,
                        child: Image.asset(
                          products[index]["image"],
                          height: 140,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(
                        products[index]["name"],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        products[index]["description"],
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        products[index]["price"],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
