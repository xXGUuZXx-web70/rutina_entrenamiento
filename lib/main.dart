import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fit Routine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFFF6D00),
        scaffoldBackgroundColor: const Color(0xFF121212),
        fontFamily: 'Roboto',
      ),
      // 📝 Definimos las rutas SIN el "const" que causaba el error
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(), // 👈 Quitamos el 'const' de aquí
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}