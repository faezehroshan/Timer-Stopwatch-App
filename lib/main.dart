import 'package:flutter/material.dart';
//import 'view/home/home.dart';
//import 'view/About/view.dart';
//import 'view/About/profile.dart';
import 'timer.dart';
import 'numpick.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(primarySwatch: Colors.grey),
        debugShowCheckedModeBanner: false,
        home: const HomeWiew());
  }
}

class HomeWiew extends StatefulWidget {
  const HomeWiew({super.key});

  @override
  State<HomeWiew> createState() => _HomeWiewState();
}

class _HomeWiewState extends State<HomeWiew> {
  int current = 0;
  List<Widget> pages = [const Timers(), const Numpick()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: current,
        unselectedFontSize: 18,
        selectedFontSize: 20,
        elevation: 8,
        selectedItemColor: Colors.blue.shade800,
        unselectedItemColor: Colors.grey.shade600,
        backgroundColor: Colors.grey.shade300,
        onTap: (value) {
          setState(() {
            current = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(
                Icons.timer,
                size: 30,
              ),
              label: "Stopwatch"),
          BottomNavigationBarItem(
              icon: Icon(
                Icons.av_timer,
                size: 30,
              ),
              label: "Timer"),
        ],
      ),
      body: pages[current],
    );
  }
}
