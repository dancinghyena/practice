import 'package:flutter/material.dart';

class header extends StatelessWidget {
  const header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: const AssetImage("assets/profile.png"),
            radius: 25,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "hello there",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text("welcome"),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 235, 193, 230),
              borderRadius: BorderRadius.circular(10),
            ),
            child: IconButton(
              onPressed: () {
                print("icon button clicked");
              },
              icon: const Icon(Icons.notifications),
            ),
          ),
        ],
      ),
    );
  }
}
