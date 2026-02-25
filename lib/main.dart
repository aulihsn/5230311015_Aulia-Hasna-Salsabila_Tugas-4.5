import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Center(child: SizedBox(width: 390, child: HomePage())),
    );
  }
}

//////////////////////////////////////////////////
// HOME PAGE (TRAVEL APP STYLE)
//////////////////////////////////////////////////

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> wisata = const [
    {
      "nama": "Candi Borobudur",
      "lokasi": "Magelang",
      "deskripsi":
          "Candi Borobudur merupakan salah satu warisan budaya dunia yang berada di Magelang. Tempat ini terkenal dengan arsitektur batu yang megah serta pemandangan alam yang indah, terutama saat matahari terbit. Banyak wisatawan datang untuk menikmati suasana tenang sekaligus belajar sejarah dan budaya.",
      "gambar": "assets/candiborobudur.jpg",
    },
    {
      "nama": "Punthuk Setumbu",
      "lokasi": "Magelang",
      "deskripsi":
          "Punthuk Setumbu dikenal sebagai spot terbaik untuk melihat sunrise dengan latar belakang Candi Borobudur yang diselimuti kabut pagi. Suasananya sejuk dan cocok bagi pengunjung yang ingin menikmati pemandangan alam sambil bersantai.",
      "gambar": "assets/phutukstumbu.webp",
    },
    {
      "nama": "Ketep Pass",
      "lokasi": "Magelang",
      "deskripsi":
          "Ketep Pass menawarkan panorama pegunungan yang luas dengan pemandangan Gunung Merapi dan Merbabu. Selain udara yang segar, tempat ini juga menyediakan area edukasi tentang aktivitas gunung berapi sehingga cocok untuk wisata keluarga.",
      "gambar": "assets/Ketep Pass.png",
    },
    {
      "nama": "Silancur Highland",
      "lokasi": "Magelang",
      "deskripsi":
          "Silancur Highland menjadi salah satu destinasi favorit untuk camping dan menikmati lanskap pegunungan. Tempat ini terkenal dengan hamparan awan dan suasana alam yang menenangkan, terutama saat pagi dan sore hari.",
      "gambar": "assets/Silancur Highland Magelang.png",
    },
    {
      "nama": "Nepal Van Java",
      "lokasi": "Magelang",
      "deskripsi":
          "Nepal Van Java merupakan desa wisata unik di lereng Gunung Sumbing yang terkenal dengan rumah warna-warni bertingkat. Selain panorama yang menarik, pengunjung juga dapat merasakan suasana pedesaan yang asri dan ramah.",
      "gambar": "assets/Nepal-van-Java.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),

      body: Column(
        children: [
          // HEADER BIRU ALA TRAVELOKA
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 50,
              bottom: 25,
              left: 20,
              right: 20,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff1E88E5), Color(0xff42A5F5)],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hi, Aulia 👋", style: TextStyle(color: Colors.white70)),
                SizedBox(height: 4),
                Text(
                  "Explore Magelang",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // LIST WISATA
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: wisata.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Center(
                          child: SizedBox(
                            width: 390,
                            child: DetailPage(data: wisata[index]),
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // FOTO BESAR
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(18),
                          ),
                          child: Image.network(
                            wisata[index]["gambar"]!,
                            width: double.infinity,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                wisata[index]["nama"]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                wisata[index]["lokasi"]!,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////
// DETAIL PAGE
//////////////////////////////////////////////////

class DetailPage extends StatelessWidget {
  final Map<String, String> data;

  const DetailPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),

      appBar: AppBar(
        title: Text(data["nama"]!),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            data["gambar"]!,
            width: double.infinity,
            height: 230,
            fit: BoxFit.cover,
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              data["deskripsi"]!,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
