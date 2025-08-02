import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Resume',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // รูปตนเอง
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                // borderRadius: BorderRadius.circular(100),
                child: Image.asset(
                  'assets/images/gg.png',
                  height: 180,
                  width: 180,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 24),

              Text(
                'My Resume',
                style: GoogleFonts.lato(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 10, 26),
                ),
              ),
              const SizedBox(height: 16),
              // ชื่อนามสกุล
              Text(
                'ชื่อ-นามสกุล: ธีรวัฒน์ อยู่สุข',
                style: GoogleFonts.lato(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 12),
              // ภูมิลำเนา
              Text(
                'ภูมิลำเนา: จังหวัดลำปาง',
                style: GoogleFonts.lato(fontSize: 20),
              ),
              const SizedBox(height: 12),
              // งานอดิเรก
              Text(
                'งานอดิเรก: เล่นเกม, ฟังเพลง',
                style: GoogleFonts.lato(fontSize: 20),
              ),
              const SizedBox(height: 24),
              // ประวัติการศึกษา
              Text(
                'ประวัติการศึกษา',
                style: GoogleFonts.lato(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 12),
              // ประถม
              ListTile(
                leading: const Icon(Icons.school, color: Colors.brown),
                title: Text(
                  'ประถมศึกษา: โรงเรียนบ้านใหม่สามัคคี ปีที่จบ 2559',
                  style: GoogleFonts.lato(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
              // มัธยมต้น
              ListTile(
                leading: const Icon(Icons.school, color: Colors.orange),
                title: Text(
                  'มัธยมต้น: โรงเรียนแจ้ห่มวิทยา                     ปีที่จบ 2562',
                  style: GoogleFonts.lato(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
              // มัธยมปลาย
              ListTile(
                leading: const Icon(Icons.school, color: Colors.green),
                title: Text(
                  'มัธยมปลาย: โรงเรียนแจ้ห่มวิทยา        ปีที่จบ 2565',
                  style: GoogleFonts.lato(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
