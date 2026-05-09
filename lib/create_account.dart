import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_myapp.dart';

// -------------------------------
// StatefulWidget หลัก: CreateAccount
// -------------------------------
class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // -------------------------------
      // ส่วนบน: AppBar (หัวเรื่อง + คำอธิบาย)
      // -------------------------------
      appBar: AppBar(
        toolbarHeight: 200, // กำหนดความสูงของ AppBar ให้มากขึ้น
        title: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // โลโก้ + ชื่อแอป
              Row(
                children: [
                  Icon(Icons.account_balance, size: 40),
                  SizedBox(width: 5),
                  Text(
                    "Wealth Ledger",
                    style: GoogleFonts.gravitasOne(fontSize: 26),
                  ),
                ],
              ),
              const SizedBox(height: 45),

              // หัวข้อ Create Account
              Text(
                "Create Account",
                style: GoogleFonts.archivoBlack(fontSize: 35),
              ),
              const SizedBox(height: 1),

              // คำอธิบายสั้น ๆ
              const Text(
                "Establish your secure client portal to begin precise asset tracking.",
                softWrap: true,
                overflow: TextOverflow.visible,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
              ),
            ],
          ),
        ),
      ),

      // -------------------------------
      // ส่วนกลาง: ฟอร์มกรอกข้อมูล
      // -------------------------------
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(35),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Full name
                Text(
                  "Full name",
                  style: GoogleFonts.archivoBlack(
                    fontWeight: FontWeight.w100,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 0.5),
                TextField(
                  keyboardType: TextInputType.name,
                  decoration: const InputDecoration(
                    hintText: "thattarit phonset",
                    hintStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w100,
                    ),
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Professional Email
                Text(
                  "Professional Email",
                  style: GoogleFonts.archivoBlack(
                    fontWeight: FontWeight.w100,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 0.5),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: "sattawat@hotmail.com",
                    hintStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w100,
                    ),
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Secure Password
                Text(
                  "Secure Password",
                  style: GoogleFonts.archivoBlack(
                    fontWeight: FontWeight.w100,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 0.5),
                TextField(
                  obscureText: true, // ซ่อนรหัสผ่าน
                  decoration: const InputDecoration(
                    hintText: "**********",
                    hintStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w100,
                    ),
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                // ปุ่ม Create Account
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginMyapp(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown[900],
                    foregroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    fixedSize: const Size.fromHeight(60),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Create Account",
                        style: GoogleFonts.archivoBlack(
                          fontWeight: FontWeight.w300,
                          fontSize: 16,
                        ),
                      ),

                      SizedBox(width: 10),
                      Icon(
                        Icons.arrow_forward,
                        size: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 1),

                // ลิงก์ Sign in
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text(
                      "Already manage an account?",
                      style: TextStyle(color: Colors.brown, fontSize: 17),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginMyapp(),
                          ),
                        );
                      },
                      child: Text(
                        "Sign in",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.green[900],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),

      // -------------------------------
      // ส่วนล่าง: Bottom Navigation (ข้อความความปลอดภัย)
      // -------------------------------
      bottomNavigationBar: Container(
        height: 130,
        alignment: Alignment.topRight,
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Row(
          children: const [
            Icon(Icons.lock, size: 25),
            SizedBox(width: 5),
            Text(
              "Bank-Grade Security",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 30),
            Icon(Icons.verified, size: 25),
            SizedBox(width: 5),
            Text("Trusted Platform"),
          ],
        ),
      ),
    );
  }
}
