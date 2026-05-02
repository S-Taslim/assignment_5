import 'package:flutter/material.dart';
import 'package:taslim_194/home_page.dart';
import 'package:taslim_194/coverter_page.dart';
import 'package:taslim_194/widgets/login_form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      theme: ThemeData.dark().copyWith(
        textTheme: ThemeData.dark().textTheme.apply(
          fontFamily: 'PlayfairDisplay',
        ),
        primaryTextTheme: ThemeData.dark().textTheme.apply(
          fontFamily: 'PlayfairDisplay',
        ),
      ),
      home: const Scaffold(
        body: Center(child: SingleChildScrollView(child: LoginForm())),
      ),
    );
  }
}
