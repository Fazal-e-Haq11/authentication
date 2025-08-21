import 'package:authentication/auth/login_screen.dart';
import 'package:authentication/auth/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:authentication/home_screen.dart';
import 'package:authentication/splash_screen.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Authentication',
      theme: ThemeData(
        appBarTheme: AppBarTheme(backgroundColor: Colors.yellow.shade800),
        scaffoldBackgroundColor: Colors.lightBlue.shade900,
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Colors.black),
          bodyMedium: TextStyle(color: Colors.black),
          bodySmall: TextStyle(color: Colors.black),
          titleLarge: TextStyle(color: Colors.black),
          titleMedium: TextStyle(color: Colors.black),
          titleSmall: TextStyle(color: Colors.black),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow.shade800,
            foregroundColor: Colors.black,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        'SignupScreen': (context) => SignupScreen(),
        'LoginScreen': (context) => LoginScreen(),
        'HomeScreen': (context) => HomeScreen(),
      },
    );
  }
}
