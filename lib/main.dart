import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system, // Bonus: Dark Mode support
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Bonus feature: Example action
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("FAB Clicked!")),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Image
            CircleAvatar(
              radius: screenWidth * 0.15,
              backgroundImage: const AssetImage('assets/profile.png'),
            ),
            const SizedBox(height: 16),

            // Name & Bio
            const Text(
              'Osim',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Flutter Developer | Tech Enthusiast',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Info Cards
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text('Location'),
                subtitle: const Text('Rajshahi, Bangladesh'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.school),
                title: const Text('Education'),
                subtitle: const Text('B.Sc in Computer Science'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.code),
                title: const Text('Skills'),
                subtitle: const Text('Flutter, Dart, OOP, GitHub'),
              ),
            ),
            const SizedBox(height: 20),

            // Social Media Icons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.facebook, size: 32, color: Colors.blue),
                SizedBox(width: 20),
                Icon(Icons.link, size: 32, color: Colors.black),
                SizedBox(width: 20),
                Icon(Icons.email, size: 32, color: Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
