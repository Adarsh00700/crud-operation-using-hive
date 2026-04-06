import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Student {
  String name;
  String course;

  Student(this.name, this.course);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: StudentScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class StudentScreen extends StatefulWidget {
  @override
  _StudentScreenState createState() => _StudentScreenState();
}

class _StudentScreenState extends State<StudentScreen> {
  List<Student> students = [];

  TextEditingController nameController = TextEditingController();
  TextEditingController courseController = TextEditingController();

  int? editingIndex;

  void addOrUpdateStudent() {
    if (editingIndex == null) {
      // CREATE
      students.add(Student(nameController.text, courseController.text));
    } else {
      // UPDATE
      students[editingIndex!] = Student(
        nameController.text,
        courseController.text,
      );
      editingIndex = null;
    }

    nameController.clear();
    courseController.clear();
    setState(() {});
  }

  void editStudent(int index) {
    nameController.text = students[index].name;
    courseController.text = students[index].course;
    editingIndex = index;
  }

  void deleteStudent(int index) {
    students.removeAt(index);
    setState(() {});
  }

  void showForm() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(editingIndex == null ? "Add Student" : "Update Student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: courseController,
              decoration: InputDecoration(labelText: "Course"),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              addOrUpdateStudent();
              Navigator.pop(context);
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple CRUD App")),
      floatingActionButton: FloatingActionButton(
        onPressed: showForm,
        child: Icon(Icons.add),
      ),
      body: students.isEmpty
          ? Center(child: Text("No Data"))
          : ListView.builder(
              itemCount: students.length,
              itemBuilder: (_, index) {
                return ListTile(
                  title: Text(students[index].name),
                  subtitle: Text(students[index].course),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () => editStudent(index),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteStudent(index),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
