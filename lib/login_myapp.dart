import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dashboard.dart';

class LoginMyapp extends StatefulWidget {
  const LoginMyapp({super.key});

  @override
  State<LoginMyapp> createState() => _LoginMyappState();
}

class _LoginMyappState extends State<LoginMyapp> {
  bool _isrememberme = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,

        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_balance, size: 50),
            SizedBox(height: 20),
            Text(
              "Wealth Ledger",
              style: GoogleFonts.gravitasOne(
                fontSize: 30,
                fontWeight: FontWeight.w300,
              ),
            ),
            SizedBox(height: 20),
            const Text(
              "Professional Management",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            //SizedBox(height: 20,)
          ],
        ),
        toolbarHeight: 200,
        centerTitle: true,
        //backgroundColor: Colors.brown,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Email Address",
                  style: GoogleFonts.archivoBlack(
                    fontWeight: FontWeight.w100,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 6),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email_outlined),
                    hintText: "sopoon245@hotmail.com",
                    hintStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w100,
                    ),
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 2,
                    ),
                  ),
                ),

                SizedBox(height: 30),
                Text(
                  "Secure Password",
                  style: GoogleFonts.archivoBlack(
                    fontWeight: FontWeight.w100,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 6),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock_open_outlined),
                    hintText: "**********",
                    hintStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w100,
                    ),
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 2,
                    ),
                  ),
                ),

                Row(
                  children: [
                    SizedBox(
                      height: 120,
                      width: 20,
                      child: Checkbox(
                        value: _isrememberme,
                        onChanged: (bool? value) {
                          setState(() {
                            _isrememberme = value ?? false;
                          });
                        },
                        activeColor: const Color(0xff2e3d49),
                      ),
                    ),

                    const SizedBox(width: 10),
                    Text(
                      "Remember device",
                      style: TextStyle(
                        color: Colors.brown,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Forget Password?",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Dashboard(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown[900],
                    foregroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    fixedSize: Size.fromHeight(60),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        "Access Ledger",
                        style: GoogleFonts.archivoBlack(
                          fontSize: 17,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.arrow_forward,
                        size: 25,
                        fontWeight: FontWeight.w900,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.brown[200],
        height: 130,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Authorized personnel only.",
              style: TextStyle(fontSize: 18),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "Security Policy",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
