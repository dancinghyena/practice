import 'package:flutter/material.dart';
import 'package:flutter_practice/main.dart';
import 'package:flutter_practice/to_do.dart';

class TaskBox extends StatefulWidget {
  final ToDo toDo;
  final VoidCallback onDelete;
  final void Function(int) ontoggle;

  const TaskBox({
    super.key,
    required this.toDo,
    required this.onDelete,
    required this.ontoggle,
  });

  State<TaskBox> createState() => _TaskBoxState();
}

class _TaskBoxState extends State<TaskBox> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 197, 194, 228),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Flexible(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "${widget.toDo.title}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Icon(Icons.menu),
                        Text("${widget.toDo.counter} tasks "),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color.fromARGB(235, 251, 5, 5),
                    width: 3,
                  ),
                ),
                child: IconButton(
                  onPressed: widget.onDelete,
                  icon: Icon(Icons.close),

                  color: Colors.red,
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),

          Divider(color: Colors.black, thickness: 1),
          Container(
            height: 80,
            child: ListView.builder(
              itemCount: widget.toDo.counter,
              itemBuilder: (BuildContext context, int index) {
                return Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        widget.ontoggle(index);
                      },
                      icon: Icon(Icons.check),
                    ),
                    AnimatedDefaultTextStyle(
                      style: TextStyle(
                        color: widget.toDo.tasks[index].complete
                            ? const Color.fromARGB(255, 5, 236, 28)
                            : const Color.fromARGB(255, 0, 0, 0),
                        decoration: widget.toDo.tasks[index].complete
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                      duration: Duration(milliseconds: 50),
                      child: Text(widget.toDo.tasks[index].name),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
