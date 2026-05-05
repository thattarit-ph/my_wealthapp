import 'package:flutter/material.dart';

class AddEntry extends StatefulWidget {
  const AddEntry({super.key});

  @override
  State<AddEntry> createState() => _AddEntryState();
}

class _AddEntryState extends State<AddEntry> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: appbar(),

        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          children: [
            Container(
              padding: EdgeInsets.all(30),
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: Colors.brown.shade100, width: 0.5),
                  left: BorderSide(color: Colors.brown.shade100, width: 0.5),
                  right: BorderSide(color: Colors.brown.shade100, width: 0.5),
                  top: BorderSide(color: Colors.brown.shade100, width: 0.5),
                ),
              ),

              child: Column(
                children: [
                  Container(
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: TabBar(
                      indicator: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      labelColor: Colors.green,
                      unselectedLabelColor: Colors.brown,
                      tabs: [
                        Tab(text: "EXPENSE"),
                        Tab(text: "INCOME"),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: 100,
                    child: TabBarView(
                      children: [
                        Center(
                          child: Text(
                            "TRANSACTION AMOUNT",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.brown.shade200,
                            ),
                          ),
                        ),

                        Center(
                          child: Text(
                            "TRANSACTION AMOUNT",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.brown.shade200,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(30),
              height: 500,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: Colors.brown.shade100, width: 0.5),
                  left: BorderSide(color: Colors.brown.shade100, width: 0.5),
                  right: BorderSide(color: Colors.brown.shade100, width: 0.5),
                  top: BorderSide(color: Colors.brown.shade100, width: 0.5),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("TRANSATION DATE"),
                  SizedBox(height: 10),
                  TextField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      suffixIcon: Icon(Icons.date_range),
                      hintText: "10/21/2024",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w100,
                      ),
                      border: OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  Text("CATEGERY"),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void iris() {}

  AppBar appbar() {
    return AppBar(
      toolbarHeight: 60,
      elevation: 2,
      shadowColor: Colors.brown.shade100,

      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(
            child: Text(
              "New Entry",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.check_circle_outline, color: Colors.brown, size: 35),
        ),
      ],
      leading: IconButton(
        onPressed: () {},
        icon: Icon(Icons.arrow_back, size: 35),
      ),
    );
  }
}
