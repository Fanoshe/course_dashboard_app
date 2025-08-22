name:// main.dart file 
import 'package:flutter/material.dart';

void main() {
  runApp(CourseDashboardApp());
}

class CourseDashboardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Course Dashboard",
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  String selectedCategory = "None";
  double buttonSize = 60.0;

  final List<Map<String, String>> courses = [
    {"name": "Mobile App Development", "instructor": "Mr.Botway Emmanuel"},
    {"name": "PhP", "instructor": "Mr.P.M Sarfo"},
    {"name": "Programming with Python", "instructor": "Mr.Michael Ayitey"},
    {"name": "Information Security", "instructor": "Mr.Jacob Mensah"},
    {"name": "Networking", "instructor": "Mr. Andrea"},
  ];

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Confirm Logout"),
        content: Text("Are you sure you want to exit the app?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
            child: Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      // Home Page
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Home", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _showExitDialog,
              child: Text("Logout"),
            ),
            SizedBox(height: 30),

            // Animated Button
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              width: buttonSize,
              height: buttonSize,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(shape: CircleBorder()),
                onPressed: () {
                  setState(() {
                    buttonSize = buttonSize == 60.0 ? 100.0 : 60.0;
                  });
                },
                child: Icon(Icons.school, size: 30),
              ),
            ),
          ],
        ),
      ),

      // Courses Page
      ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.book, color: Colors.deepPurple),
              title: Text(courses[index]["name"]!),
              subtitle: Text("Instructor: ${courses[index]["instructor"]}"),
            ),
          );
        },
      ),

      // Profile Page
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Profile", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            // Course Category Dropdown
            DropdownButton<String>(
              value: selectedCategory == "None" ? null : selectedCategory,
              hint: Text("Select Course Category"),
              items: ["Science", "Arts", "Technology"]
                  .map((category) => DropdownMenuItem<String>(
                        value: category,
                        child: Text(category),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
            ),
            SizedBox(height: 20),
            Text("Selected Category: $selectedCategory",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Course Dashboard"),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabSelected,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Courses"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
