import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuizPage(),
    );
  }
}

class QuizPage extends StatelessWidget {
  // Data jawaban sesuai soal PDF
  final List<Map<String, String>> answers = [
    {
      "soal": "1. Perbedaan DART dan FLUTTER",
      "jawaban": "Dart adalah bahasa pemrograman (buatan Google), sedangkan Flutter adalah framework UI yang menggunakan bahasa Dart untuk membuat aplikasi."
    },
    {
      "soal": "2. Sejarah Flutter",
      "jawaban": "Dimulai dengan nama kode 'Sky' (2015), rilis versi Alpha (2017), dan rilis resmi versi 1.0 pada Desember 2018."
    },
    {
      "soal": "3. Komponen Layout Flutter",
      "jawaban": "Container (pembungkus), Row (horizontal), Column (vertikal), Stack (tumpukan), dan ListView (scrollable)."
    },
    {
      "soal": "4. Elemen Child pada List",
      "jawaban": "Biasanya menggunakan widget ListTile, Card, Container, atau Text yang disusun di dalam properti 'children'."
    },
    {
      "soal": "5. Desain Aplikasi Mobile",
      "jawaban": "Harus memperhatikan User Experience (UX), konsistensi, navigasi yang mudah, dan responsivitas layar."
    },
  ];

  QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER IDENTITAS
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Quiz 1",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "Mobile Programming (TC14)",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  // --- ISI DATA DIRI DI SINI ---
                  const Text("NIM: [202311017]"), 
                  const Text("Nama: Muhammad Zidan Ibrahim"),
                  const Text("Kelas: TI23K1"),
                  // -----------------------------
                  const Divider(thickness: 2, height: 30),
                ],
              ),
            ),
            
            // LIST JAWABAN (Scrollable)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: answers.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 15),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            answers[index]['soal']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            answers[index]['jawaban']!,
                            style: const TextStyle(fontSize: 14),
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
      ),
    );
  }
}