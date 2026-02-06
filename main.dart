import 'package:flutter/material.dart';

void main() {
  runApp(const StudentManagerApp());
}

class StudentManagerApp extends StatelessWidget {
  const StudentManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const StudentListScreen(),
    );
  }
}

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  // Our list starts empty or with one example
  final List<Map<String, String>> students = [];

  // Controllers to grab the text from the input fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController gradeController = TextEditingController();

  void _addStudent() {
    if (nameController.text.isEmpty || idController.text.isEmpty) return;

    setState(() {
      students.add({
        "name": nameController.text,
        "id": idController.text,
        "grade": gradeController.text.toUpperCase(),
      });
    });

    // Clear the fields after adding
    nameController.clear();
    idController.clear();
    gradeController.clear();
    Navigator.of(context).pop(); // Close the popup
  }

  void _showInputForm() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Student'),
        content: Column(
          mainAxisSize: MainAxisSize.min, // Make the popup wrap the content
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Student Name')),
            TextField(controller: idController, decoration: const InputDecoration(labelText: 'Student ID')),
            TextField(controller: gradeController, decoration: const InputDecoration(labelText: 'Grade')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: _addStudent, child: const Text('Add Record')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Management')),
      body: students.isEmpty
          ? const Center(child: Text('No records found. Tap + to add.'))
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: students.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(students[index]['name']![0])),
                    title: Text(students[index]['name']!),
                    subtitle: Text('ID: ${students[index]['id']}'),
                    trailing: Text(
                      students[index]['grade']!,
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showInputForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}