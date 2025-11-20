import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_akhir/detail.dart';
import 'package:project_akhir/add_product.dart'; // ★ NEW

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double scale1 = 1.0;
  double scale2 = 1.0;
  double scale3 = 1.0;
  double scale4 = 1.0;

  // ★ DATA PRODUK (bisa nambah / edit / delete)
  List<Map<String, dynamic>> products = [
    {
      "name": "Skinly Cleanser",
      "price": 45000,
      "category": "Cleansing",
      "image": "assets/facewash.png",
      "description":
          "Cleanser lembut yang dapat membersihkan wajah tanpa membuat kulit kering.",
      "ingredients": "Aqua, Glycerin, Niacinamide, Rose Extract",
      "rate": "5/5",
    },
    {
      "name": "Skinly Sunscreen",
      "price": 60000,
      "category": "Protection",
      "image": "assets/sunscreen.png",
      "description": "Melindungi kulit dari paparan sinar UV dengan SPF 50+ PA+++.",
      "ingredients": "Zinc, Titanium Dioxide, Vitamin E",
      "rate": "5/5",
    },
    {
      "name": "Skinly Moisturizer",
      "price": 55000,
      "category": "Moisturizing",
      "image": "assets/moist.png",
      "description": "Melembapkan kulit hingga 24 jam.",
      "ingredients": "Hyaluronic Acid, Aloe Vera",
      "rate": "5/5",
    },
    {
      "name": "Skinly Serum",
      "price": 80000,
      "category": "Treatment",
      "image": "assets/serum.png",
      "description": "Serum untuk meratakan warna kulit dan mengurangi bekas jerawat.",
      "ingredients": "Niacinamide 10%, Vitamin C",
      "rate": "5/5",
    },
    {
      "name": "Skinly Toner",
      "price": 50000,
      "category": "Cleansing",
      "image": "assets/toner.png",
      "description": "Membersihkan pori-pori dan menenangkan kulit.",
      "ingredients": "Aloe Vera, Chamomile",
      "rate": "5/5",
    },
    {
      "name": "Skinly LipBalm",
      "price": 95000,
      "category": "Treatment",
      "image": "assets/lipbalm.png",
      "description": "Melembapkan bibir dan memberi rona lembut.",
      "ingredients": "Beeswax, Shea Butter, Tint",
      "rate": "5/5",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ★ FAB ADD PRODUCT
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xffffc6d9),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final newProduct = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddProductPage(
                onAdd: (newProduct) {
                  setState(() {
                    products.add(newProduct);
                  });
                },
              ), // file baru
            ),
          );

          if (newProduct != null) {
            setState(() {
              products.add(newProduct);
            });
          }
        },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(),
              const SizedBox(height: 10),
              buildMenuWithProducts(),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- HEADER ----------
  Widget buildHeader() {
    return Container(
      width: double.infinity,
      height: 230,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/background1.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Hi, Aya!",
            style: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Color.fromARGB(255, 255, 212, 226),
            ),
          ),
          const SizedBox(height: 8),
          Text("Your Skin’s Best Friend.",
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[800])),
          const SizedBox(height: 20),

          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              height: 45,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 236, 236).withOpacity(0.5),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey),
                  const SizedBox(width: 10),
                  Text("Search...",
                      style: GoogleFonts.poppins(color: Colors.grey[600])),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- MENU + GRID PRODUCT ----------
  Widget buildMenuWithProducts() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, -4),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // MENU ICONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              menuIcon("CLEANSING", "assets/icon1.png", scale1,
                  () => setState(() => scale1 = 0.9),
                  () => setState(() => scale1 = 1.0)),
              menuIcon("PROTECTION", "assets/icon2.png", scale2,
                  () => setState(() => scale2 = 0.9),
                  () => setState(() => scale2 = 1.0)),
              menuIcon("MOISTURIZING", "assets/icon3.png", scale3,
                  () => setState(() => scale3 = 0.9),
                  () => setState(() => scale3 = 1.0)),
              menuIcon("TREATMENT", "assets/icon4.png", scale4,
                  () => setState(() => scale4 = 0.9),
                  () => setState(() => scale4 = 1.0)),
            ],
          ),

          const SizedBox(height: 22),
          Text("Popular Products",
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),

          // GRID PRODUK
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.68,
            ),
            itemBuilder: (context, index) {
              final p = products[index];
              return GestureDetector(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailPage(
                        product: Map<String, dynamic>.from(p),

                        // DELETE
                        onDelete: () {
                          setState(() {
                            products.removeAt(index);
                          });
                        },

                        // EDIT
                        onEdit: (updated) {
                          setState(() {
                            products[index] = updated;
                          });
                        },
                      ),
                    ),
                  );
                },
                child: buildProductCard(p),
              );
            },
          ),
        ],
      ),
    );
  }

  // ---------- MENU ICON ----------
  Widget menuIcon(String title, String iconPath, double scale,
      VoidCallback onDown, VoidCallback onUp) {
    return GestureDetector(
      onTapDown: (_) => onDown(),
      onTapUp: (_) => onUp(),
      onTapCancel: onUp,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),
        scale: scale,
        child: Column(
          children: [
            Container(
              width: 65,
              height: 65,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 236, 236),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset(iconPath),
            ),
            const SizedBox(height: 8),
            Text(title,
                style: GoogleFonts.poppins(
                    fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  // ---------- CARD PRODUK ----------
  Widget buildProductCard(Map<String, dynamic> p) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 236, 236),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),

          // ★ FOTO PRODUK MELENGKUNG
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: SizedBox(
              height: 140,
              child: _buildImageWidget(p["image"]),
            ),
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              p["name"],
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 6),
          Text(p["category"],
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[700])),

          const SizedBox(height: 6),
          Text("Rp ${p["price"]}",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700, fontSize: 14, color: Colors.grey[600])),
        ],
      ),
    );
  }

  // tampilkan file atau asset
  Widget _buildImageWidget(String path) {
    try {
      if (path.startsWith('assets/')) {
        return Image.asset(path, fit: BoxFit.contain);
      } else {
        final file = File(path);
        return Image.file(file, fit: BoxFit.cover);
      }
    } catch (e) {
      return const Icon(Icons.image, size: 48, color: Colors.grey);
    }
  }
}
