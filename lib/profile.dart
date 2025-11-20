import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int selectedTab = 0;

  // === Fungsi buka URL ===
  void _openInstagram() async {
    final Uri url = Uri.parse('https://www.instagram.com/bluuey.a/');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak dapat membuka Instagram';
    }
  }

  void _openWhatsApp() async {
    final Uri url = Uri.parse('https://wa.me/6285608764779');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak dapat membuka WhatsApp';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              //=== HEADER ===
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFFE4EC), Color(0xFFF9F6F7)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 30),

                    // Foto Profile
                    const CircleAvatar(
                      radius: 55,
                      backgroundImage: AssetImage('assets/profile.png'),
                    ),
                    const SizedBox(height: 10),

                    //=== Nama & Info ===
                    Text(
                      'Aieya',
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Influencer  |  📍Malang",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // === Data Sosial ===
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStat("1.5M", "Likes"),
                          _buildStat("12k", "Followers"),
                          _buildStat("23", "Following"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // === Tombol edit info ===
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF9D8DA),
                        foregroundColor: Colors.black87,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 10),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.edit, size: 18),
                      label: Text(
                        "Edit Profile Info",
                        style:
                            GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),

              // ===== TAB MENU =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    // Tab Info - Post - Vid
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildTab("Info", 0),
                        _buildTab("Post", 1),
                        _buildTab("Vid", 2),
                      ],
                    ),
                    const SizedBox(height: 15),

                    //=== Animated Tab Content ===
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                      child: IndexedStack(
                        key: ValueKey<int>(selectedTab),
                        index: selectedTab,
                        children: [
                          _buildInfoSection(),
                          _buildPostSection(),
                          _buildVidSection(),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // === Bagian Statistik ===
  Widget _buildStat(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // === Tab ===
  Widget _buildTab(String text, int index) {
    bool isSelected = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Column(
        children: [
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight:
                  isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected ? Colors.black87 : Colors.grey[600],
            ),
          ),
          const SizedBox(height: 5),
          if (isSelected)
            Container(
              height: 3,
              width: 30,
              decoration: BoxDecoration(
                color: const Color(0xFFF9D8DA),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
        ],
      ),
    );
  }

  // === INFO SECTION ===
  Widget _buildInfoSection() {
    return Column(
      key: const ValueKey(0),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoBox("FULLNAME", "Zahra Nur Aulia"),
        _infoBox("CLASS, NO", "XI-RPL 7, 35"),
        _infoBox("CONTACT PERSON", "+62 856 0876 4779",
            onTap: _openWhatsApp),
        _infoBox("INSTAGRAM", "@bluuey.a", onTap: _openInstagram),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildPostSection() {
    return Center(
      key: const ValueKey(1),
      child: Text(
        "Belum ada post",
        style: GoogleFonts.poppins(color: Colors.grey),
      ),
    );
  }

  Widget _buildVidSection() {
    return Center(
      key: const ValueKey(2),
      child: Text(
        "Belum ada video",
        style: GoogleFonts.poppins(color: Colors.grey),
      ),
    );
  }

  // === BOX INFO (bisa diklik) ===
  Widget _infoBox(String title, String value, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFCEEEF),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey[600],
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: onTap != null ? Colors.blueAccent : Colors.black,
                decoration:
                    onTap != null ? TextDecoration.underline : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
