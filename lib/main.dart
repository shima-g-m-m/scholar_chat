import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:scholar_chat/screens/chat_page.dart';
import 'package:scholar_chat/screens/login_screen.dart';
import 'package:scholar_chat/screens/register_screen.dart';
import 'package:scholar_chat/screens/splash_screen.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp.scholarChat());
}

class MyApp extends StatelessWidget {
  const MyApp.scholarChat({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        SplashScreen.id: (context) => const SplashScreen(),
        'LoginScreen': (context) => LoginScreen(),
        RegisterScreen.id: (context) => RegisterScreen(),
        ChatPage.id: (context) => ChatPage(),
      },
      initialRoute: SplashScreen.id,
    );
  }
}