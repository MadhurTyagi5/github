import 'package:flutter/material.dart';


void main() {
  runApp(const GithubCloneApp());
}
// The root widget, sets up the app's theme
class GithubCloneApp extends StatelessWidget {
  const GithubCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GitHub Clone',
      // We'll use a dark theme to match the GitHub mobile app
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D1117),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF161B22),
          elevation: 0,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF161B22),
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          // 'fixed' makes sure all labels are visible
          type: BottomNavigationBarType.fixed,
        ),
      ),
      
    );
  }
}
// This widget manages the bottom navigation bar and switching between pages
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // A list of the different pages we can navigate to
  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Body will show the selected page from the list
      body: _pages[_selectedIndex],
      // The bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            
            icon: Badge(
              label: const Text('12'),
              child: const Icon(Icons.notifications_outlined),
            ),
            label: 'Notifications',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Text(
              'My Work',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          
          
          ListTile(
            leading: const Icon(Icons.bug_report_outlined),
            title: const Text('Issues'),
            trailing: const Text('8'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.merge_type),
            title: const Text('Pull Requests'),
            trailing: const Text('3'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.book_outlined),
            title: const Text('Repositories'),
            trailing: const Text('42'),
            onTap: () {},
          ),

          const Divider(),

          // "Favorites" Section Header
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Text(
              'Favorites',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          
          
          ListTile(
            leading: const Icon(Icons.book_outlined),
            title: const Text('flutter/flutter'),
            subtitle: const Text('A popular UI toolkit'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}