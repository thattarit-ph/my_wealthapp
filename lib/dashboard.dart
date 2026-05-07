import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// -------------------------------
// StatefulWidget หลัก: Dashboard
// -------------------------------
class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(), // เรียกใช้ AppBar ที่แยกออกมา
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 50),

          // -------------------------------
          // ส่วนหัว: เดือน + คำอธิบาย
          // -------------------------------
          Text(
            "March 2024",
            style:GoogleFonts.gravitasOne(fontSize: 30,),
          ),
          const SizedBox(height: 6),
          const Text(
            "Monthly summary of recorded transactions.",
            style: TextStyle(fontSize: 17),
          ),
          const SizedBox(height: 20),

          // -------------------------------
          // ปุ่ม Add Entry
          // -------------------------------
          Align(
            alignment: Alignment.centerLeft,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown[900],
                foregroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                minimumSize: const Size(150, 50),
              ),
              child:  Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, size: 20,fontWeight: FontWeight.bold),
                  SizedBox(width: 5),
                  Text("Add Entry", style: GoogleFonts.archivoBlack(fontSize: 15)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // -------------------------------
          // Summary Cards (Income / Expenses)
          // -------------------------------
          const SummaryCard(
            title: "Total Income",
            dateRange: "MARCH 1 - 31",
            amount: "\$15,700.00",
          ),
          const SizedBox(height: 10),
          const SummaryCard(
            title: "Total Expenses",
            dateRange: "MARCH 1 - 31",
            amount: "\$5,770.00",
          ),
          const SizedBox(height: 40),

          // -------------------------------
          // Transaction History
          // -------------------------------
          Text(
            "Transaction History",
            style: GoogleFonts.archivoBlack(fontSize: 20,),
          ),
          const SizedBox(height: 15),

          // สร้างรายการประวัติแบบ List.generate
          ...List.generate(
            5,
            (index) => const TransactionListItem(
              date: "MAR 01",
              title: "Executive Salary",
              amount: "+\$12,500.00",
              iconData: Icons.add_box,
              iconColor: Colors.lightBlue,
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
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "DASHBOARD",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "HISTORY"),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box),
            label: "ADD ENTRY",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "PROFILE"),
        ],
      ),
    );
  }

  // -------------------------------
  // AppBar แยกออกมาเป็น method
  // -------------------------------
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      actions: const [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: FlutterLogo(size: 20),
        ),
      ],
      toolbarHeight: 50,
      backgroundColor: Colors.white,
      shadowColor: Colors.brown[100],
      elevation: 3,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(13),
            child: Icon(Icons.account_balance, size: 25),
          ),
          const SizedBox(width: 5),
          Text(
            "HERITAGE FINANCE",
            style: GoogleFonts.archivoBlack( fontSize: 20),
          ),
        ],
      ),
    );
  }
}

// -------------------------------
// Custom Widget: SummaryCard
// -------------------------------
class SummaryCard extends StatelessWidget {
  final String title;
  final String dateRange;
  final String amount;

  const SummaryCard({
    super.key,
    required this.title,
    required this.dateRange,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 170,
      width: double.infinity,
      // กว้างเต็มหน้าจอ
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.brown, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          Text(dateRange, style: const TextStyle(fontSize: 13)),
          const Spacer(), // ดันตัวเลขลงไปด้านล่าง
          Text(amount, style: const TextStyle(fontSize: 50)),
        ],
      ),
    );
  }
}

// -------------------------------
// Custom Widget: TransactionListItem
// -------------------------------
class TransactionListItem extends StatelessWidget {
  final String date;
  final String title;
  final String amount;
  final IconData iconData;
  final Color iconColor;

  const TransactionListItem({
    super.key,
    required this.date,
    required this.title,
    required this.amount,
    required this.iconData,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 0.5),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.brown.shade100, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),

        // ✅ ใช้ SingleChildScrollView ครอบ Row โดยตรง
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // --- ฝั่งซ้าย: วันที่ + ไอคอน + ชื่อ ---
              Row(
                children: [
                  SizedBox(
                    width: 50,
                    child: Text(
                      date,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: iconColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(iconData, size: 20, color: iconColor),
                  ),
                  const SizedBox(width: 15),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 40),

              // --- ฝั่งขวา: ยอดเงิน + ปุ่ม Action ---
              Row(
                children: [
                  Text(
                    amount,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: amount.contains('+') ? Colors.teal : Colors.red,
                    ),
                  ),
                  const SizedBox(width: 15),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.edit_outlined,
                      size: 20,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(width: 15),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.delete, size: 20, color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
