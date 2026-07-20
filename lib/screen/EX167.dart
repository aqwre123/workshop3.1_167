import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; 
import 'models/ph.dart'; // 📌 แก้ไข Path การดึงข้อมูลพนักงานให้ถูกต้อง

class EX167 extends StatefulWidget {
  const EX167({super.key});

  @override
  State<EX167> createState() => _EX167State(); // 📌 แก้ไขให้เป็นชื่อหน้า 167
}

class _EX167State extends State<EX167> { // 📌 แก้ไขชื่อ State ให้ตรงกัน
  // 1. ตัวแปร bgColors ประกาศไว้ภายใน State Class
  final List<Color> bgColors = [
    Colors.amberAccent,
    Colors.lightBlueAccent,
    Colors.redAccent,
    Colors.orangeAccent,
    Colors.deepPurpleAccent,
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: emp.length, // ตัวแปร emp ถูกดึงมาจากไฟล์ models/ph.dart
      itemBuilder: (context, index) {
        return _buildEmployeeCard(index); 
      },
    );
  } // 📌 จบฟังก์ชัน build

  // 2. ฟังก์ชันนี้อยู่ "ภายใน" คลาส _EX167State เรียบร้อยแล้ว
  Widget _buildEmployeeCard(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bgColors[index % bgColors.length],
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  emp[index].FirstandLastName,
                  style: GoogleFonts.charm(
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Text(
                  "ชื่อเล่น : ${emp[index].Nickname}",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "อายุ : ${emp[index].Age} ปี",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "บ้านเกิด : ${emp[index].hometown}",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "อาหารโปรด : ${emp[index].Favoritefood}",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "กิจกรรมโปรด : ${emp[index].Favoriteactivities}",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              emp[index].photo.image, 
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
} // 📌 ปีกกาปิดอันสุดท้ายของคลาส _EX167State ย้ายมาอยู่ตรงนี้แทน