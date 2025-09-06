import 'package:flutter/material.dart';
import 'welcome_screen.dart';

void main() {
  runApp(const PulsarMessenger());
}

class PulsarMessenger extends StatefulWidget {
  const PulsarMessenger({Key? key}) : super(key: key);

  @override
  State<PulsarMessenger> createState() => _PulsarMessengerState();
}

class _PulsarMessengerState extends State<PulsarMessenger> {
  bool _isDarkTheme = false;

  void _toggleTheme() {
    setState(() {
      _isDarkTheme = !_isDarkTheme;
      print("Theme toggled to ${_isDarkTheme ? 'dark' : 'light'}");
    });
  }

  @override
  Widget build(BuildContext context) {
    print("Building PulsarMessenger with ${_isDarkTheme ? 'dark' : 'light'} theme");
    return MaterialApp(
      title: 'Pulsar Messenger',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF1C2526),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1C2526),
          foregroundColor: Colors.white,
        ),
      ),
      themeMode: _isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      home: WelcomeScreen(
        isDarkTheme: _isDarkTheme,
        onCallback: _toggleTheme,
      ),
    );
  }
}