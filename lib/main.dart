import 'package:flutter/material.dart';
import 'second_page.dart';
import 'package:praktikum2/detail_mahasiswa_page.dart';
import 'package:praktikum2/models/mahasiswa.dart';
import 'second_page_with_data.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';

// import halaman baru
import 'profile_page.dart';
import 'input_mahasiswa_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  Mahasiswa? mahasiswa;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Main Page")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Kasus 1: Pindah halaman tanpa data
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SecondPage()),
                  );
                },
                child: const Text("Go to Second Page"),
              ),

              const SizedBox(height: 16),

              // Kasus 2: Pindah halaman dengan data
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SecondPageWithData(
                        nama: "Galih",
                        umur: 20,
                        alamat: "Bekasi",
                      ),
                    ),
                  );
                },
                child: const Text("Berpindah dengan data"),
              ),

              const SizedBox(height: 16),

              // Kasus 3: Pindah halaman dengan object
              ElevatedButton(
                onPressed: () {
                  final mhs = mahasiswa!;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailMahasiswaPage(mhs: mhs),
                    ),
                  );
                },
                child: const Text("Detail Mahasiswa Object"),
              ),

              const SizedBox(height: 16),

              // Latihan 1: Profile Page
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ProfilePage()),
                  );
                },
                child: const Text("Profile Page"),
              ),

              const SizedBox(height: 16),

              // Latihan 2: Input Mahasiswa dengan return data
              ElevatedButton(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const InputMahasiswaPage()),
                  );

                  if (result != null && result is Mahasiswa) {
                    setState(() {
                      mahasiswa = result;
                    });
                  }
                },
                child: const Text("Input Mahasiswa"),
              ),

              const SizedBox(height: 16),

              // Tampilkan data mahasiswa kalau ada
              if (mahasiswa != null) ...[
                Text("Nama: ${mahasiswa!.nama}"),
                Text("Umur: ${mahasiswa!.umur}"),
                Text("Alamat: ${mahasiswa!.alamat}"),
                Text("Kontak: ${mahasiswa!.kontak}"),
                const SizedBox(height: 16),

                // Latihan 3: Tombol Call
                ElevatedButton(
                  onPressed: () async {
                    final Uri telUri =
                        Uri(scheme: 'tel', path: mahasiswa!.kontak);
                    if (await canLaunchUrl(telUri)) {
                      await launchUrl(telUri,
                          mode: LaunchMode.externalApplication);
                    } else {
                      // ignore: use_build_context_synchronously
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Tidak bisa membuka aplikasi Telepon"),
                        ),
                      );
                    }
                  },
                  child: const Text("Call"),
                ),
              ],

              const SizedBox(height: 16),

              // Kasus 4: Panggil Activity diluar flutter (default nomor)
              ElevatedButton(
                onPressed: () async {
                  final Uri telUri = Uri(scheme: 'tel', path: '0899999999');
                  if (await canLaunchUrl(telUri)) {
                    await launchUrl(telUri,
                        mode: LaunchMode.externalApplication);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Tidak ada aplikasi Telepon di perangkat ini",
                        ),
                      ),
                    );
                  }
                },
                child: const Text("Panggil Nomor Default"),
              ),

              const SizedBox(height: 16),

              // Buka kamera
              ElevatedButton(
                onPressed: () async {
                  final ImagePicker picker = ImagePicker();
                  final XFile? image =
                      await picker.pickImage(source: ImageSource.camera);
                  if (image != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Gambar tersimpan di ${image.path}"),
                      ),
                    );
                  }
                },
                child: const Text("Buka Kamera"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
