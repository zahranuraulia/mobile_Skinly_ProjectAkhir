import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';

class AddProductPage extends StatefulWidget {
  final Function(Map<String, dynamic>) onAdd; // callback kirim data ke homepage

  const AddProductPage({super.key, required this.onAdd});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller TextField
  final nameC = TextEditingController();
  final priceC = TextEditingController();
  final categoryC = TextEditingController();
  final descC = TextEditingController();
  final ingC = TextEditingController();

  File? selectedImage;

  // PICK IMAGE
  Future pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() => selectedImage = File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Product", style: GoogleFonts.poppins()),
        backgroundColor: const Color.fromARGB(255, 255, 236, 236),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // PRODUCT NAME
              Text("Product Name", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextFormField(
                controller: nameC,
                validator: (value) => value!.isEmpty ? "Nama tidak boleh kosong" : null,
                decoration: _inputDecoration("Enter product name"),
              ),
              const SizedBox(height: 18),

              // PRICE
              Text("Price", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextFormField(
                controller: priceC,
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? "Harga tidak boleh kosong" : null,
                decoration: _inputDecoration("Enter price"),
              ),
              const SizedBox(height: 18),

              // CATEGORY
              Text("Category", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextFormField(
                controller: categoryC,
                validator: (value) => value!.isEmpty ? "Kategori tidak boleh kosong" : null,
                decoration: _inputDecoration("Enter category"),
              ),
              const SizedBox(height: 18),

              // DESCRIPTION
              Text("Description", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextFormField(
                controller: descC,
                maxLines: 3,
                decoration: _inputDecoration("Enter description"),
              ),
              const SizedBox(height: 18),

              // INGREDIENTS
              Text("Ingredients", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextFormField(
                controller: ingC,
                maxLines: 3,
                decoration: _inputDecoration("Enter ingredients"),
              ),
              const SizedBox(height: 18),

              // IMAGE PICKER
              Text("Product Image", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),

              GestureDetector(
                onTap: pickImage,
                child: Container(
                  width: double.infinity,
                  height: 170,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: selectedImage == null
                      ? Center(
                          child: Text("Tap to pick image",
                              style: GoogleFonts.poppins(color: Colors.grey)),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            selectedImage!,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 30),

              // BUTTON ADD PRODUCT
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 236, 236),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (selectedImage == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Please pick an image")),
                        );
                        return;
                      }

                      final newProduct = {
                        "name": nameC.text,
                        "price": int.tryParse(priceC.text) ?? 0,
                        "category": categoryC.text,
                        "description": descC.text,
                        "ingredients": ingC.text,
                        "rate": "5/5",
                        "image": selectedImage!.path, // Path File Image
                      };

                      widget.onAdd(newProduct);   // kirim ke homepage
                      Navigator.pop(context);     // balik halaman
                    }
                  },

                  child: Text("Add Product", style: GoogleFonts.poppins(fontSize: 16)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // STYLING INPUT
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.poppins(color: Colors.grey),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    );
  }
}
