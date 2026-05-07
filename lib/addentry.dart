import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// StatefulWidget หลักของหน้า AddEntry
class AddEntry extends StatefulWidget {
  const AddEntry({super.key});

  @override
  State<AddEntry> createState() => _AddEntryState();
}

class _AddEntryState extends State<AddEntry> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // จำนวน Tab (Expense / Income)
      child: Scaffold(
        appBar: appbar(), // เรียกใช้ AppBar ที่สร้างแยกไว้

        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          children: [
            // -------------------------------
            // ส่วนบน: Transaction Amount + TabBar
            // -------------------------------
            Container(
              padding: const EdgeInsets.all(30),
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.brown.shade100, width: 0.5),
              ),
              child: Column(
                children: [
                  // TabBar สำหรับเลือก Expense / Income
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: TabBar(
                      indicatorPadding: const EdgeInsets.symmetric(
                        horizontal: -25,
                        vertical: 3,
                      ),
                      indicator: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      labelColor: Colors.green.shade900,
                      unselectedLabelColor: Colors.brown.shade400,
                      labelStyle: GoogleFonts.archivoBlack(fontSize: 18),
                      tabs:  [
                        Tab(text: "EXPENSE"),
                        Tab(text: "INCOME"),
                      ],
                    ),
                  ),

                  // เนื้อหาในแต่ละ Tab
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildTransactionAmount(), // หน้า Expense
                        _buildTransactionAmount(), // หน้า Income
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // -------------------------------
            // ส่วนกลาง: Form (Date, Quick Select, Memo)
            // -------------------------------
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.brown.shade100, width: 0.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Transaction Date
                  const Text(
                    "TRANSACTION DATE",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.date_range),
                      ),
                      hintText: "10/21/2024",
                      hintStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w100,
                      ),
                      border: const OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Quick Select
                  const Text(
                    "QUICK SELECT",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  GridView.count(
                    shrinkWrap: true,
                    // ให้ GridView หดตามเนื้อหา
                    physics: const NeverScrollableScrollPhysics(),
                    // ปิด scroll
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    children: [
                      _buildQuickButton(Icons.shopping_basket, "Groceries"),
                      _buildQuickButton(Icons.restaurant, "Dining"),
                      _buildQuickButton(Icons.home, "Housing"),
                      _buildQuickButton(Icons.directions_car, "Transport"),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Memo / Notes
                  const Text(
                    "MEMO / NOTES",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: "Additional details about this entry…",
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade400,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.brown.shade100,
                          width: 1,
                        ),
                      ),
                      contentPadding: const EdgeInsets.all(12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // -------------------------------
            // ปุ่ม Save Entry
            // -------------------------------
            Align(
              alignment: Alignment.center,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown[900],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  minimumSize: const Size(354, 60),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.save, size: 30),
                    const SizedBox(width: 10),
                    Text(
                      "Save Entry",
                      style: GoogleFonts.gravitasOne(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // -------------------------------
        // Bottom Navigation Bar
        // -------------------------------
        bottomNavigationBar: BottomNavigationBar(

          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.green.shade900,
          unselectedItemColor: Colors.brown,
          selectedLabelStyle: GoogleFonts.archivoBlack(fontSize: 10),
          unselectedLabelStyle: GoogleFonts.archivoBlack(fontSize: 10),

          items:  const[
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: "DASHBOARD",

            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.book), label: "HISTORY"),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_box),
              label: "ADD ENTRY",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "PROFILE"),
          ],
        ),
      ),
    );
  }

  // -------------------------------
  // ฟังก์ชันย่อย: Transaction Amount
  // -------------------------------
  Widget _buildTransactionAmount() {
    return Column(
      children: [
        const SizedBox(height: 20),
        Text("TRANSACTION AMOUNT", style: TextStyle(fontSize: 20,color: Colors.brown.shade400)),
        const SizedBox(height: 20),
        Row(
          children: [
            Text("\$", style: GoogleFonts.gravitasOne(fontSize: 30,color: Colors.brown.shade200)),
            const SizedBox(width: 90),
            Text(
              "0.00",
              style: GoogleFonts.gravitasOne(fontSize: 50, color: Colors.brown.shade50),
            ),
          ],
        ),
      ],
    );
  }

  // -------------------------------
  // ฟังก์ชันย่อย: Quick Select Button
  // -------------------------------
  Widget _buildQuickButton(IconData icon, String label) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Colors.brown.shade100),
        ),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      ),
      onPressed: () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: Colors.green.shade900),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.brown,
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------
  // ฟังก์ชันย่อย: AppBar
  // -------------------------------
  AppBar appbar() {
    return AppBar(
      toolbarHeight: 60,
      elevation: 2,
      shadowColor: Colors.brown.shade100,
      title:  Text(
        "New Entry",
        style: GoogleFonts.gravitasOne(fontSize: 25, fontWeight: FontWeight.bold,color: Colors.brown.shade900,),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon:  Icon(
            Icons.check_circle_outline,
            color: Colors.brown.shade900,
            size: 30,
          ),
        ),
      ],
      leading: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.arrow_back, size: 35),
      ),
    );
  }
}
