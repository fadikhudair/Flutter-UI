
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  final String studentName = "Fadi Hamada Marwan Khadair";
  final int studentID = 20212353;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(studentName: studentName, studentID: studentID),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String studentName;
  final int studentID;
  MyHomePage({required this.studentName, required this.studentID});
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "Al-Azhar",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                TextSpan(
                  text: " University",
                  style: TextStyle(fontStyle: FontStyle.italic, fontSize: 14),
                ),
                TextSpan(
                  text: " in Gaza",
                  style: TextStyle(
                    letterSpacing: 4,
                    fontSize: 16,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
          ),
        ),
        drawer: Drawer(
          width: 350,
          elevation: 25,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.teal),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Text(
                        studentName[0],
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "ID: $studentID",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Name: $studentName",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                title: Text(
                  "fadihdyg12@gmail.com",
                  style: TextStyle(
                    color: Color.fromARGB(255, 128, 128, 128),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                leading: Icon(
                  Icons.mail,
                  color: Color.fromARGB(255, 128, 128, 128),
                ),
                onTap: () {},
              ),
              Divider(thickness: 1),
              ListTile(
                title: Text(
                  "Inbox",
                  style: TextStyle(
                    color: Color.fromARGB(255, 128, 128, 128),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                leading: Icon(
                  Icons.inbox,
                  color: Color.fromARGB(255, 128, 128, 128),
                ),
                onTap: () {},
              ),
              ListTile(
                title: Text(
                  "Contact Us",
                  style: TextStyle(
                    color: Color.fromARGB(255, 128, 128, 128),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                leading: Icon(
                  Icons.people,
                  color: Color.fromARGB(255, 128, 128, 128),
                ),
                onTap: () {},
              ),
              ListTile(
                title: Text(
                  "Offers",
                  style: TextStyle(
                    color: Color.fromARGB(255, 128, 128, 128),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                leading: Icon(
                  Icons.local_offer,
                  color: Color.fromARGB(255, 128, 128, 128),
                ),
                onTap: () {},
              ),
            ],
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Table(
                // border: TableBorder.all(color: Colors.grey),
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                children: [
                  _buildTableRow('Subject', 'Subject hours', isHeader: true),
                  _buildTableRow('Math', '3'),
                  _buildTableRow('Physics', '4'),
                ],
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.teal,
          child: Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          height: 85,
          shape: CircularNotchedRectangle(),
          notchMargin: 8.0,
          color: Colors.grey,
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.black,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
            currentIndex: 0,
            onTap: (_) {},
            type: BottomNavigationBarType.fixed,
            elevation: 0,
          ),
        ),
      ),
    );
  }

  TableRow _buildTableRow(String col1, String col2, {bool isHeader = false}) {
    return TableRow(
      children: [
        _buildTableCell(col1, isHeader),
        _buildTableCell(col2, isHeader),
      ],
    );
  }

  Widget _buildTableCell(String text, bool isHeader) {
    return Container(
      width: 150,
      margin: EdgeInsets.all(4),
      padding: EdgeInsets.all(8),
      color: isHeader ? Colors.amber : Colors.grey[500],
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
