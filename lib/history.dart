import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "March 2024",
              style: GoogleFonts.robotoSlab(
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),

            Text(
              "Stable net worth growth with consistent interest accruals.",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  "NET CASH FLOW",
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 10),
                ),
                Spacer(),
                Text(
                  "+ \$12,482.50",
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Colors.green.shade900,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            Container(
              height: 125,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.brown.shade100),
              ),

              child: Column(
                children: [
                  Container(
                    height: 45,
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.search,
                          size: 20,
                          fontWeight: FontWeight.w300,
                        ),
                        hintText: "Search...",
                        hintStyle: TextStyle(
                          fontSize: 18,
                          height: 3.5,
                          fontWeight: FontWeight.w300,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.zero,
                          borderSide: BorderSide(color: Colors.brown.shade100),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),

                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.date_range, color: Colors.black),
                            Text("Date", style: TextStyle(color: Colors.black)),
                          ],
                        ),
                      ),
                      SizedBox(width: 11),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.filter_list, color: Colors.black),
                            Text(
                              "Category",
                              style: TextStyle(color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 11),
                      Spacer(),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(90, 40),
                          backgroundColor: Colors.brown.shade900,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                        ),
                        child: Text(
                          "Apply",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  height: 30,
                  width: 500,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.brown.shade100),
                  ),

                  child: Text(
                    "Today - March 28",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(border: Border.all(color: Colors.brown.shade100)),
                  constraints: BoxConstraints(maxHeight: 310),
                  child: ListView(
                    children: [
                      ...List.generate(
                        6,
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
                ),
              ],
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
    //backgroundColor: Colors.brown,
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
