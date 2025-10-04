import 'package:flutter/material.dart';
import 'package:pascual_assignment_3/components/questions.dart';
import 'package:pascual_assignment_3/components/title_home.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool toPlay = false;

  void startPlay() {
    setState(() {
      toPlay = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 50, 215, 252),
      body: toPlay ? Questions() : TitleHome(startPlay),
    );
  }
}
