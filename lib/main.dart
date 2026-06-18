import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
import 'widgets/auth_wrapper.dart';

void main() async {
  // 1. Critical: Ensure Flutter is ready
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // 2. Attempt to initialize Firebase (will fail gracefully if config is missing)
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Firebase Startup Warning: $e");
    // We continue so the app still shows the UI
  }
  
  runApp(
    MultiProvider(
      providers: [
        Provider<AuthService>(
          create: (_) => AuthService(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vlue Rides',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          primary: Colors.blue,
          secondary: Colors.green,
        ),
      ),
      // AuthWrapper will show LoginScreen if Firebase isn't ready or user isn't logged in
      home: const AuthWrapper(),
    );
  }
}
