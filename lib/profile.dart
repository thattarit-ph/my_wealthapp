import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: Container(
        padding: EdgeInsets.all(30),
        child: ListView(
          children: [
            SizedBox(height: 20),
            Align(
              child: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    "https://i.pinimg.com/736x/e9/7a/92/e97a923c927e861ac86ffa3874edde9d.jpg",
                    width: 100,
                    height: 100,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                "Alexander Heritage",
                style: GoogleFonts.robotoSlab(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 5),
            Container(
              height: 25,
              padding: EdgeInsets.symmetric(horizontal: 70),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent.shade100,
                ),
                child: Text(
                  "PRIVATE WEALTH CLIENT",

                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.green.shade900,
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.brown.shade800,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  height: 280,
                  width: double.infinity,
                ),
                Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    color: Colors.brown.shade700,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Membership Tier : Heritage Black",
                        style: GoogleFonts.robotoSlab(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 25,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Enjoy exclusive access to global concierge and premium lending rates.",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.brown.shade200,
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {},

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.tealAccent.shade700,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          "View Benefits",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5),
                ),
                backgroundColor: Colors.white,
                padding: EdgeInsets.all(15),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.account_box_sharp,
                    size: 60,
                    color: Colors.grey.shade700,
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Personal \nInformation",
                        style: GoogleFonts.robotoSlab(
                          fontSize: 25,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "MANAGE PPERSONAL \nDETAILS",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(
                    Icons.chevron_right,
                    size: 30,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5),
                ),
                backgroundColor: Colors.white,
                padding: EdgeInsets.all(15),
              ),
              child: Row(
                children: [
                  Icon(Icons.shield, size: 60, color: Colors.grey.shade700),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Security \nPrivacy",
                        style: GoogleFonts.robotoSlab(
                          fontSize: 25,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "PROTECT YOUR ASSETS",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(
                    Icons.chevron_right,
                    size: 30,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5),
                ),
                backgroundColor: Colors.white,
                padding: EdgeInsets.all(15),
              ),
              child: Row(
                children: [
                  Icon(Icons.save, size: 60, color: Colors.grey.shade700),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Linked \nAccounts",
                        style: GoogleFonts.robotoSlab(
                          fontSize: 25,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "EXTERNAL \nINSTITUTIONS",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(
                    Icons.chevron_right,
                    size: 30,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5),
                ),
                backgroundColor: Colors.white,
                padding: EdgeInsets.all(15),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.file_copy_sharp,
                    size: 60,
                    color: Colors.grey.shade700,
                  ),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Document \nVault",
                        style: GoogleFonts.robotoSlab(
                          fontSize: 25,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "TAX & LEGAL PAPERS",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(
                    Icons.chevron_right,
                    size: 30,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
            ),
            SizedBox(height: 80),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5),
                ),

                padding: EdgeInsets.all(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout, size: 25, color: Colors.grey.shade900),
                  SizedBox(width: 20),
                  Text(
                    "LOG OUT OF HERITAGE \n            FINANCE",
                    style: TextStyle(color: Colors.grey.shade900, fontSize: 13),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                "    Your session is secured by end-to-end"
                "\n encryption. Last login from London. UK at"
                "\n                            09.42 AM.",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

AppBar appBar() {
  return AppBar(
    automaticallyImplyLeading: false,
    toolbarHeight: 40,

    leading: Icon(Icons.account_balance, size: 30),
    title: Text(
      "Heritage Finance",
      style: GoogleFonts.robotoSlab(fontSize: 20, fontWeight: FontWeight.w600),
    ),
    actions: [Icon(Icons.adb, size: 30)],
    backgroundColor: Colors.white,
    shadowColor: Colors.brown,
    elevation: 0.5,
  );
}
