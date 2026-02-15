import 'package:flutter/material.dart';
import 'login_page.dart';
import 'models/user.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<User> _registeredUsers = [
    User(
      email: 'test@test.com',
      password: 'password123',
      name: 'Test User',
      address: '123 Test Street',
    ),

    User(
      email: '3li23esto@gmail.com',
      password: 'password123',
      name: 'Elsie',
      address: 'esto re 143 ave',
    ),
  ];

  void _registerUser(User user) {
    setState(() {
      _registeredUsers.add(user);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TalkLah!',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: LoginPage(
        registeredUsers: _registeredUsers,
        onRegister: _registerUser,
      ),
    );
  }
}