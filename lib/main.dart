import 'package:flutter/material.dart';
import 'signup_page.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'room_list_page.dart';

class SessionManager {
  static final Map<String, String> _registeredUsers = {
    'cullen@gmail.com': 'Carlisle Cullen',
  };

  static void registerUser(String email, String fullName) {
    _registeredUsers[email.toLowerCase().trim()] = fullName;
  }

  static String getUserName(String email) {
    final cleanedEmail = email.toLowerCase().trim();
    if (_registeredUsers.containsKey(cleanedEmail)) {
      return _registeredUsers[cleanedEmail]!;
    }
    String prefix = email.split('@')[0];
    return prefix[0].toUpperCase() + prefix.substring(1);
  }
}

void main() {
  runApp(const HotelBookingApp());
}

class HotelBookingApp extends StatelessWidget {
  const HotelBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotel Reservation App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFFDE7), 
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF800020), 
          primary: const Color(0xFF800020), 
          secondary: const Color(0xFFD32F2F), 
          surface: const Color(0xFFFFFDE7),
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFFFFFDE7), 
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFFF9C4), 
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: Color(0xFF800020), width: 2),
          ),
          labelStyle: const TextStyle(color: Color(0xFF5D4037)), 
        ),
      ),
      initialRoute: '/signup',
      routes: {
        '/signup': (context) => const SignupPage(),
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/room_list': (context) => const RoomListPage(),
      },
    );
  }
}
