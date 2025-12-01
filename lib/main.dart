import 'package:flutter/material.dart';
import 'package:wingbandxapp/welcome_screen.dart';

void main() {
  runApp(const WingbandXApp());
}

class WingbandXApp extends StatelessWidget {
  const WingbandXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WingbandX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'SF Pro', // or your app font
      ),
      home: const WelcomeScreen(),
    );
  }
}
