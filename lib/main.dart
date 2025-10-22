import 'package:flutter/material.dart';
import 'package:localeventsapp/ui/login_page.dart'; // Import the login page

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PIET Local Events ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
        primaryColor: const Color.fromARGB(255, 219, 63, 7),
      ),
      home: const LoginPage(), // Set LoginPage as the home screen
    );
  }
}
