import 'package:flutter/material.dart';

PreferredSizeWidget myAppBar() {
  return AppBar(
    backgroundColor: const Color.fromARGB(232, 255, 254, 254),
    title: Row(
      children: [
        Image.asset(
          "assets/logo.png",
          height: kToolbarHeight,
          fit: BoxFit.fitHeight,
        ),
        const SizedBox(width: 8),
        const Text(
          "To Do",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 66, 131, 181),
          ),
        ),
      ],
    ),
  );
}
