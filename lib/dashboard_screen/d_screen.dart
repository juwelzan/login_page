// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';

class DScreen extends StatelessWidget {
  DScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as Map;
    return Scaffold(
      appBar: AppBar(title: Text("DashBoard"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Name : ${data["name"]} "),
            Text("Email : ${data["email"]}"),
            Text("Password : ${data["password"]} "),
            Text("BrithDay : ${data["brithday"]}"),
          ],
        ),
      ),
    );
  }
}
