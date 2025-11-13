import 'package:flutter/material.dart';
import 'package:lagi/bmi.dart'; // Pastikan file ini ada
import 'package:lagi/calculator.dart'; // Pastikan file ini ada
import 'package:lagi/todolist.dart'; // Pastikan file ini ada
import 'package:lagi/splashcreen.dart'; // Pastikan file ini ada
import 'package:lagi/WeatherPage.dart'; // Pastikan nama file dan kelas sesuai
import 'package:lagi/ContactPage.dart'; // Pastikan nama file dan kelas sesuai

// --- Class Model MenuCard ---
class MenuCard {
  final String title;
  final IconData icon;
  final Color color;
  final Widget route;
  final String description;

  MenuCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.route,
    required this.description,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Daftar MenuCard LENGKAP
  final List<MenuCard> _menuItems = [
    MenuCard(
      title: "BMI Calculator",
      icon: Icons.monitor_weight_outlined,
      color: Colors.blue,
      route: const BMI(), // Asumsi BMI adalah const
      description: "Calculate your Body Mass Index",
    ),
    MenuCard(
      title: "To-Do List",
      icon: Icons.checklist_rounded,
      color: Colors.green,
      route: const Todo(), // Asumsi Todo adalah const
      description: "Manage your daily tasks",
    ),
    MenuCard(
      title: "Calculator",
      icon: Icons.calculate_outlined,
      color: Colors.orange,
      route: const Calculator(), // Asumsi Calculator adalah const
      description: "Perform quick calculations",
    ),
    MenuCard(
      title: "Cuaca",
      icon: Icons.cloud_outlined,
      color: Colors.blueAccent,
      // PENTING: Gunakan 'const' karena kita sudah memperbaikinya di WeatherPage
      route: const WeatherPage(), 
      description: "Check the weather forecast",
    ),
    MenuCard(
      title: "Kontak",
      icon: Icons.contacts_outlined,
      color: Colors.teal,
      // PENTING: Gunakan 'const' karena kita sudah memperbaikinya di ContactPage
      route: const ContactPage(), 
      description: "Manage your contact list",
    ),
  ];

  // --- FUNGSI BARU: MENAMPILKAN DIALOG BIODATA ---
  void _showBiodataDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Biodata Saya'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Divider(),
                Text('Nama: Sandyningtias Prajnyautami Putri', style: TextStyle(fontSize: 16)),
                SizedBox(height: 8),
                Text('NIM: 152019040', style: TextStyle(fontSize: 16)),
                SizedBox(height: 8),
                Text('Jurusan: Teknik Informatika', style: TextStyle(fontSize: 16)),
                SizedBox(height: 8),
                Text('Email: sandyputri18@mhs.itenas.ac.id', style: TextStyle(fontSize: 16)),
                Divider(),
                Text('Aplikasi ini dibuat sebagai Ujian Tengah Semester (UTS).'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Tutup'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- Bagian Drawer (Menu Samping) ---
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                // Warna DrawerHeader diubah menjadi biru seperti tema
                color: Colors.blue, 
              ),
              child: const Text(
                'Menu Utama',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.screen_lock_portrait),
              title: const Text('Splashscreen'),
              onTap: () {
                // Menggunakan pushReplacement untuk kembali ke Splashscreen
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const SplashScreen()),
                );
              },
            ),
          ],
        ),
      ),
      // --- Bagian Body ---
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade100,
              Colors.purple.shade50,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom App Bar (Welcome Sandy! dan Ikon Biodata)
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    // Ikon Menu Drawer
                    Builder(
                      builder: (BuildContext context) {
                        return IconButton(
                          icon: const Icon(Icons.apps_rounded, size: 30),
                          onPressed: () {
                            Scaffold.of(context).openDrawer();
                          },
                          color: Colors.black,
                        );
                      },
                    ),
                    const SizedBox(width: 16),
                    const Text(
                      "Welcome Sandy!",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    // IKON BIODATA (BARU)
                    IconButton( 
                      icon: const Icon(Icons.person_outline, size: 30),
                      onPressed: _showBiodataDialog, // PANGGIL FUNGSI BIODATA
                      color: Colors.black,
                    ),
                  ],
                ),
              ),

              // Menu Description
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Pilih fitur yang ingin Anda gunakan:",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // --- Grid Menu Cards ---
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      // PERBAIKAN LAYOUT: childAspectRatio 1.25 agar 5 kartu muat
                      childAspectRatio: 1.25, 
                    ),
                    itemCount: _menuItems.length,
                    itemBuilder: (context, index) {
                      return _buildMenuCard(_menuItems[index]);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget untuk Membangun Setiap Kartu Menu ---
  Widget _buildMenuCard(MenuCard menu) {
    return InkWell(
      onTap: () {
        // Navigasi ke halaman tujuan
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => menu.route),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: menu.color.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Background Design (Lingkaran)
              Positioned(
                right: -20,
                top: -20,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: menu.color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                left: -40,
                bottom: -40,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: menu.color.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: menu.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        menu.icon,
                        color: menu.color,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      menu.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      menu.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}