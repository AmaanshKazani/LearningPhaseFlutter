import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'NotesPage.dart';
import 'TodoPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> quotes = [
      "Don't give up – Keep going!",
      "Placement chahiye na bhai? Work!",
      "Push yourself, because no one else will.",
      "Stay positive, work hard, make it happen.",
      "Don’t watch the clock; do what it does. Keep going.",
    ];

    return Column(
      children: [
        const SizedBox(height: 16),
        CarouselSlider(
          items: quotes.map((quote) => Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                quote,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color: Colors.black87,
                ),
              ),
            ),
          )).toList(),
          options: CarouselOptions(
            height: 120,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
          ),
        ),
        const SizedBox(height: 24),

        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            padding: const EdgeInsets.all(12),
            children: List.generate(4, (index) {
              final List<String> gridTitles = [
                "Notes",
                "Timetable",
                "Resources",
                "To-Do"
              ];
              final List<IconData> gridIcons = [
                Icons.book,
                Icons.schedule,
                Icons.link,
                Icons.check_circle 
              ];

              return GestureDetector(
                onTap: () {
                  if (gridTitles[index] == "Notes") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NotesPage()),
                    );
                  } else if (gridTitles[index] == "To-Do") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ToDoPage()),
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade200,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(gridIcons[index], size: 40, color: Colors.deepOrange),
                        const SizedBox(height: 10),
                        Text(
                          gridTitles[index],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

// Profile Page
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Profile Page", style: TextStyle(fontSize: 24)),
    );
  }
}

// Settings Page
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Settings Page", style: TextStyle(fontSize: 24)),
    );
  }
}

// HomeScreen with Bottom Navigation
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    ProfilePage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7C0), 
      appBar: AppBar(
        title: const Text(
          "StudyMate",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1C242D),
      ),
      body: _pages[_selectedIndex],

     

      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: const Color(0xFF1C242D),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() => _selectedIndex = index);
          },
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
          ],
        ),
      ),
    );
  }
}


void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: HomeScreen(),
));
