import 'package:flutter/material.dart';

class Progress extends StatelessWidget {
  final int count;
  final Color widcolor;
  final Icon myicon;
  final String text1;
  final String text2;

  const Progress({
    super.key,
    required this.count,
    required this.widcolor,
    required this.myicon,
    required this.text1,
    required this.text2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: widcolor,
        borderRadius: BorderRadius.circular(10),
      ),

      child: Column(
        children: [
          Row(children: [myicon, const SizedBox(width: 10), Text(text1)]),
          Align(alignment: Alignment.centerLeft, child: Text("$count  $text2")),
        ],
      ),
    );
  }
}
