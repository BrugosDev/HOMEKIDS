import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "SUA_API_KEY",
      appId: "SUA_APP_ID",
      messagingSenderId: "SUA_MESSAGING_SENDER_ID",
      projectId: "SUA_PROJECT_ID",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Text(
            "HOMEKIDS conectado ao Firebase 🚀",
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}