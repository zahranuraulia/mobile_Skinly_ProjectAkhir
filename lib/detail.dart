import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class ProductDetailPage extends StatefulWidget {
  final Map<String, dynamic> product;
  final VoidCallback onDelete;
  final Function(Map<String, dynamic>) onEdit;

  const ProductDetailPage({
    super.key,
    required this.product,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  bool isFavorite = false;

  // controllers and image for edit popup
  late TextEditingController nameC;
  late TextEditingController catC;
  late TextEditingController priceC;
  late TextEditingController descC;
  late TextEditingController ingC;
  File? pickedImageFile;

  @override
  void initState() {
    super.initState();
    nameC = TextEditingController(text: widget.product["name"]);
    catC = TextEditingController(text: widget.product["category"]);
    priceC = TextEditingController(text: widget.product["price"].toString());
    descC = TextEditingController(text: widget.product["description"]);
    ingC = TextEditingController(text: widget.product["ingredients"]);
    // if product["image"] is a file path, we don't auto-load it into pickedImageFile
  }

  @override
  void dispose() {
    nameC.dispose();
    catC.dispose();
    priceC.dispose();
    descC.dispose();
    ingC.dispose();
    super.dispose();
  }

  Future pickImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? xfile = await picker.pickImage(source: ImageSource.gallery);
    if (xfile != null) {
      setState(() {
        pickedImageFile = File(xfile.path);
      });
    }
  }

  void openEditPopup() {
    // Pre-fill controllers already set in initState
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: Colors.white),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: pickImageFromGallery,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.grey[200],
                          image: pickedImageFile != null
                              ? DecorationImage(image: FileImage(pickedImageFile!), fit: BoxFit.cover)
                              : (widget.product["image"] != null
                                  ? (widget.product["image"].toString().startsWith('assets/')
                                      ? DecorationImage(image: AssetImage(widget.product["image"]), fit: BoxFit.cover)
                                      : DecorationImage(image: FileImage(File(widget.product["image"])), fit: BoxFit.cover))
                                  : null),
                        ),
                        child: pickedImageFile == null ? const Icon(Icons.add_a_photo, size: 36, color: Colors.grey) : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  Text("Name", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(controller: nameC, decoration: const InputDecoration(border: OutlineInputBorder())),
                  const SizedBox(height: 10),

                  Text("Category", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(controller: catC, decoration: const InputDecoration(border: OutlineInputBorder())),
                  const SizedBox(height: 10),

                  Text("Price", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(controller: priceC, keyboardType: TextInputType.number, decoration: const InputDecoration(border: OutlineInputBorder())),
                  const SizedBox(height: 10),

                  Text("Description", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(controller: descC, maxLines: 3, decoration: const InputDecoration(border: OutlineInputBorder())),
                  const SizedBox(height: 10),

                  Text("Ingredients", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(controller: ingC, maxLines: 3, decoration: const InputDecoration(border: OutlineInputBorder())),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancel", style: GoogleFonts.poppins())),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 255, 195, 195),
                        ),
                        onPressed: () {
                          // build updated map
                          final updated = {
                            ...widget.product,
                            "name": nameC.text,
                            "category": catC.text,
                            "price": int.tryParse(priceC.text) ?? widget.product["price"],
                            "description": descC.text,
                            "ingredients": ingC.text,
                            "image": pickedImageFile != null ? pickedImageFile!.path : widget.product["image"],
                          };

                          // callback to HomePage
                          widget.onEdit(updated);

                          Navigator.pop(context); // close popup
                          setState(() {}); // refresh detail page
                        },
                        child: Text("Save", style: GoogleFonts.poppins(color: Colors.white)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void handleDelete() {
    // call parent callback then pop detail
    widget.onDelete();
    Navigator.pop(context);
  }

  Widget _buildImage(String path, {BoxFit fit = BoxFit.cover}) {
    try {
      if (path.toString().startsWith('assets/')) {
        return Image.asset(path, fit: fit);
      } else {
        return Image.file(File(path), fit: fit);
      }
    } catch (e) {
      return const Icon(Icons.image, size: 48, color: Colors.grey);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // image header
          SizedBox(
            height: 360,
            width: double.infinity,
            child: _buildImage(p["image"], fit: BoxFit.cover),
          ),

          // top controls (back + menu)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.8),
                    child: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.8),
                    child: PopupMenuButton<String>(
                      onSelected: (v) {
                        if (v == "edit") {
                          openEditPopup();
                        } else if (v == "delete") {
                          // confirmation dialog
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text("Hapus produk?", style: GoogleFonts.poppins()),
                              content: Text("Produk akan dihapus dari homepage.", style: GoogleFonts.poppins()),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(context), child: Text("Batal", style: GoogleFonts.poppins())),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 255, 145, 207)),
                                  onPressed: () {
                                    Navigator.pop(context); // close confirm
                                    handleDelete();
                                  },
                                  child: Text("Hapus", style: GoogleFonts.poppins(color: Colors.white)),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                      itemBuilder: (_) => [
                        const PopupMenuItem(value: "edit", child: Text("Edit")),
                        const PopupMenuItem(value: "delete", child: Text("Delete")),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // draggable detail box
          DraggableScrollableSheet(
            initialChildSize: 0.56,
            minChildSize: 0.56,
            maxChildSize: 0.92,
            builder: (context, controller) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                child: SingleChildScrollView(
                  controller: controller,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // favorite button
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(isFavorite ? "Produk ditambahkan ke favorit" : "Produk dihapus dari favorit"),
                            ));
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)]),
                            child: Icon(Icons.favorite, color: isFavorite ? const Color.fromARGB(255, 255, 124, 183) : Colors.grey),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      Text(p["name"], style: GoogleFonts.poppins(fontSize: 30, fontWeight: FontWeight.w700, color: const Color.fromARGB(255, 255, 183, 207))),
                      const SizedBox(height: 2),
                      Text(p["category"], style: GoogleFonts.poppins(color: Colors.grey[700])),
                      const SizedBox(height: 8),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Rp ${p["price"]}", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w500)),
                          Text("Rate: ${p["rate"]}", style: GoogleFonts.poppins(color: const Color.fromARGB(255, 255, 221, 0))),
                        ],
                      ),

                      const SizedBox(height: 14),
                      Text("About Product", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 6),
                      Text(p["description"], style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700])),
                      const SizedBox(height: 12),
                      Text("Ingredients", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      Text(p["ingredients"], style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700])),
                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 255, 202, 220), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                          onPressed: () {},
                          child: Text("Buy Now", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                        ),
                      ),

                      const SizedBox(height: 30),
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
