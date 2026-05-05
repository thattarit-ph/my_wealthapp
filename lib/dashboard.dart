import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 50),
          const Text(
            "March 2024",
            style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            "Monthly summary of recorded transactions.",
            style: TextStyle(fontSize: 17),
          ),
          const SizedBox(height: 20),

          // ปุ่ม Add Entry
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
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                // เพิ่มบรรทัดนี้เพื่อให้ปุ่มพอดีกับเนื้อหา
                children: [
                  Icon(Icons.add, size: 20, fontWeight: FontWeight.bold),
                  SizedBox(width: 5),
                  Text("Add Entry", style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // เรียกใช้ Custom Widget แทนการเขียน Container ซ้ำๆ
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

          const Text(
            "Transaction History",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),

          // แสดงรายการประวัติ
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
    );
  }

  // แยก AppBar ออกมาเป็น method เพื่อให้เมธอด build หลักไม่อ่านยาก
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      actions: const [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 35),
          child: FlutterLogo(size: 30),
        ),
      ],
      toolbarHeight: 50,
      backgroundColor: Colors.white,
      shadowColor: Colors.brown[100],
      elevation: 3,
      title: const Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(13),
            child: Icon(Icons.account_balance, size: 25),
          ),
          SizedBox(width: 5),
          Text(
            "HERITAGE FINANCE",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------------
// แยก Custom Widgets ออกมาด้านล่าง (หรือแยกไฟล์ใหม่ไปเลยในโปรเจกต์จริง)
// -------------------------------------------------------------------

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
      // ปรับให้กว้างเต็มหน้าจอแทนฟิกซ์ 335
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

//import 'package:flutter/material.dart';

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
        color: Colors.white, // เปลี่ยนเป็นสีขาวตามรูปตัวอย่าง
        border: Border(
          bottom: BorderSide(color: Colors.brown.shade100, width: 1),
          left: BorderSide(color: Colors.brown.shade100, width: 1),
          right: BorderSide(color: Colors.brown.shade100, width: 1),
          top: BorderSide(color: Colors.brown.shade100, width: 1),

        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              // บังคับให้ Row กว้างอย่างน้อยเท่ากับขนาดหน้าจอ (minWidth)
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // แยกฝั่งซ้าย-ขวา
                  children: [
                    // --- ฝั่งซ้าย: วันที่ + ไอคอน + ชื่อ ---
                    Row(
                      children: [
                        SizedBox(
                          width: 50,
                          // กำหนดความกว้างคงที่ให้วันที่เพื่อให้ Column ตรงกัน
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
                            color: iconColor.withOpacity(0.2), // สีจางๆ ตามรูป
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

                    const SizedBox(width: 40), // ระยะห่างขั้นต่ำระหว่างสองฝั่ง
                    // --- ฝั่งขวา: ยอดเงิน + ปุ่ม Action ---
                    Row(
                      children: [
                        Text(
                          amount,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: amount.contains('+')
                                ? Colors.teal
                                : Colors.red,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Icon(
                          Icons.edit_outlined,
                          size: 20,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 15),
                        Icon(
                          Icons.delete_outline,
                          size: 20,
                          color: Colors.grey[600],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
