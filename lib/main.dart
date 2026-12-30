import 'package:flutter/material.dart';

void main() {
  runApp(YemenChatApp());
}

class YemenChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'يمن شات',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF0B7A43),
        scaffoldBackgroundColor: Color(0xFFF2F7F2),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF0B7A43),
          centerTitle: true,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF0B7A43)),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  final pages = [ChatPage(), QuizPage(), LeaderboardPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🇾🇪 يمن شات', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
      ),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Color(0xFF0B7A43),
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'الدردشة'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'المسابقات'),
          BottomNavigationBarItem(icon: Icon(Icons.leaderboard), label: 'المتصدرين'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'حسابي'),
        ],
      ),
    );
  }
}

class ChatPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('غرف الدردشة قريباً - المرحلة 2'));
  }
}

class QuizPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('مسابقات ثقافية وشعرية - المرحلة 3'));
  }
}

class LeaderboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('لوحة المتصدرين'));
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('ملفي الشخصي'));
  }
}
