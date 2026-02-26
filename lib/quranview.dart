import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuranView extends StatelessWidget {
  const QuranView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[900],
        foregroundColor: Colors.white,
        title: Text(
          "Baca Quran",
          style: GoogleFonts.pompiere(fontWeight: FontWeight.w700),
        ),
      ),
      backgroundColor: Colors.purple[100],
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          //arah scroll
          scrollDirection: Axis.vertical,
          physics: BouncingScrollPhysics(),
          //reverse itu buat ngebalikin urutan listnya, jadi yang terakhir jadi yang pertama, defaultnya itu false
          reverse: false,
          //lebarnya mengikuti ukuran childnya kalau pake true,
          //kalau false maka lebarnya mengikuti ukuran parentnya
          shrinkWrap: true,
          children: List.generate(30, (index) {
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 5,
              child: ListTile(
                leading: Image.asset('assets/ayat.png', width: 30, height: 30),
                title: Text(
                  'Juz ${index + 1}',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  'Deskripsi Juz ${index + 1}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            );
          }),
        ),
      ),

      //bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.deepPurple),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Reminder",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "favorite",
          ),
        ],
      ),
    );
  }
}
