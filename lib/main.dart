import 'package:flutter/material.dart';
import 'package:flutter_practice/header.dart';
import 'package:flutter_practice/my_app_bar.dart';
import 'package:flutter_practice/progress.dart';
import 'package:flutter_practice/task_box.dart';
import 'package:flutter_practice/to_do.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 255, 255, 255),
        ),
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int count = 3;
  late List<ToDo> cards = [];
  /*
  int get pendingCount {
    int count = 0;
    for (var i in cards) {
      for (var k in i.tasks) {
        if (!k.complete) {
          count++;
        }
      }
    }
    return count;
  }

  int get completedCount {
    int count = 0;

    for (var i in cards) {
      bool flag = true;
      for (var k in i.tasks) {
        if (!k.complete) {
          flag = false;
          break;
        }
      }
      if (flag == true) {
        count++;
      }
    }
    return count;
  }
*/
  int get pendingCount =>
      cards.expand((c) => c.tasks).where((t) => !t.complete).length;
  int get completedCount =>
      cards.where((t) => t.tasks.isNotEmpty && t.iscomplete).length;
  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 600) {
      return mobileLayout();
    } else {
      return LaptopLayout();
    }
    ;
  }

  Scaffold LaptopLayout() {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                child: Column(
                  children: [
                    header(),
                    const SizedBox(height: 10),
                    Progress(
                      count: pendingCount,
                      widcolor: const Color.fromARGB(255, 224, 161, 3),
                      myicon: Icon(Icons.refresh),
                      text1: 'pending',
                      text2: 'tasks',
                    ),
                    const SizedBox(height: 10),
                    Progress(
                      count: completedCount,
                      widcolor: const Color.fromARGB(255, 4, 173, 38),
                      myicon: Icon(Icons.check),
                      text1: 'done',
                      text2: 'tasks',
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),

            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "My To Dos",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          _showAddTaskDialog();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                        ),
                        child: Text(
                          "add",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: cards.length,
                      itemBuilder: (context, index) {
                        final todo = cards[index];
                        return TaskBox(
                          toDo: ToDo(title: todo.title, tasks: todo.tasks),
                          onDelete: () {
                            setState(() {
                              cards.remove(todo);
                            });
                          },
                          ontoggle: (index) {
                            setState(() {
                              todo.tasks[index].complete =
                                  !todo.tasks[index].complete;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Scaffold mobileLayout() {
    return Scaffold(
      appBar: myAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            header(),
            const SizedBox(height: 10),
            Progress(
              count: pendingCount,
              widcolor: const Color.fromARGB(255, 224, 161, 3),
              myicon: Icon(Icons.refresh),
              text1: 'pending',
              text2: 'tasks',
            ),
            const SizedBox(height: 10),
            Progress(
              count: completedCount,
              widcolor: const Color.fromARGB(255, 4, 173, 38),
              myicon: Icon(Icons.check),
              text1: 'done',
              text2: 'tasks',
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  final todo = cards[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: TaskBox(
                      toDo: ToDo(title: todo.title, tasks: todo.tasks),
                      onDelete: () {
                        setState(() {
                          cards.remove(todo);
                        });
                      },
                      ontoggle: (index) {
                        todo.tasks[index].complete =
                            !todo.tasks[index].complete;
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Align(
        alignment: AlignmentGeometry.bottomRight,
        child: FloatingActionButton(
          onPressed: () {
            _showAddTaskDialog();
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }

  // just checking how quickly we can type and run this program
  void _showAddTaskDialog() {
    String ToDoName = "";
    List<Task> t = [];
    TextEditingController stepController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text("Add New To do"),
              content: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: 100,
                  minWidth: 100,
                  maxHeight: 400,
                  maxWidth: 400,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      decoration: const InputDecoration(
                        hintText: "Enter to-do name",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) => ToDoName = value,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: stepController,
                            decoration: const InputDecoration(
                              hintText: "Enter task name",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            setDialogState(() {
                              t.add(Task(stepController.text));
                              stepController.clear();
                            });
                          },
                          child: Text("add task"),
                        ),
                      ],
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: t.map((Task) => Text(Task.name)).toList(),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            //Navigator.of(context).pop();
                            Navigator.of(context, rootNavigator: true).pop();
                          },
                          child: Text("exit"),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              cards.add(ToDo(title: ToDoName, tasks: t));
                            });
                            //Navigator.of(context).pop();
                            Navigator.of(context, rootNavigator: true).pop();
                          },
                          child: Text("save"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
