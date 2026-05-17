import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config/supabase_config.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://fnponofeynclekvoklyk.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZucG9ub2ZleW5jbGVrdm9rbHlrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg5NjA2NTMsImV4cCI6MjA5NDUzNjY1M30.BmpChfpvLcTZOjyFN4jUs11p0bXbmuj8BJWQVMXceLk',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: Supabase.instance.client.auth.currentSession != null
      ? const HomeScreen()
      : const LoginScreen(),
    );
  }
}