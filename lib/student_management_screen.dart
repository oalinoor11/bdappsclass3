import 'package:flutter/material.dart';

class StudentManagementScreen extends StatefulWidget {
  const StudentManagementScreen({super.key});

  @override
  State<StudentManagementScreen> createState() =>
      _StudentManagementScreenState();
}

class _StudentManagementScreenState extends State<StudentManagementScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController marksController = TextEditingController();

  final List<Student> students = [];

  String output = 'Add students to start.';

  void addStudent({
    required String name,
    required int marks,
  }) {
    if (name.isEmpty) {
      setState(() {
        output = 'Please enter student name';
      });
      return;
    }

    if (marks < 0 || marks > 100) {
      setState(() {
        output = 'Marks must be between 0 and 100';
      });
      return;
    }

    Student student = Student(
      name: name,
      marks: marks,
    );

    setState(() {
      students.add(student);
      output =
      '${student.name} added successfully\nMarks: ${student.marks}\nGrade: ${student.grade}';

      nameController.clear();
      marksController.clear();
    });
  }

  void addDemoTopperUsingFactory() {
    Student topper = Student.topper();

    setState(() {
      students.add(topper);
      output =
      'Factory Constructor Demo:\n${topper.name} added\nMarks: ${topper.marks}\nGrade: ${topper.grade}';
    });
  }

  void addFailedStudentUsingNamedConstructor() {
    Student failedStudent = Student.failed(name: 'Named Constructor Student');

    setState(() {
      students.add(failedStudent);
      output =
      'Named Constructor Demo:\n${failedStudent.name} added\nMarks: ${failedStudent.marks}\nGrade: ${failedStudent.grade}';
    });
  }

  void showTopper() {
    if (students.isEmpty) {
      setState(() {
        output = 'No student added yet';
      });
      return;
    }

    Student topper = students.reduce(
          (currentTopper, student) =>
      student.marks > currentTopper.marks ? student : currentTopper,
    );

    setState(() {
      output =
      'Topper Student:\n${topper.name}\nMarks: ${topper.marks}\nGrade: ${topper.grade}';
    });
  }

  void showFailedStudent() {
    try {
      Student failedStudent = students.firstWhere(
            (student) => student.marks < 50,
      );

      setState(() {
        output =
        'Failed Student:\n${failedStudent.name}\nMarks: ${failedStudent.marks}\nGrade: ${failedStudent.grade}';
      });
    } catch (e) {
      setState(() {
        output = 'No failed student found';
      });
    }
  }

  void showTeacher() {
    Teacher teacher = Teacher('Mr. Karim');

    setState(() {
      output = teacher.introduce();
    });
  }

  void adminLogin() {
    Admin admin = Admin();

    setState(() {
      output = admin.login();
    });
  }

  int totalMarks() => students.fold(
    0,
        (sum, student) => sum + student.marks,
  );

  double averageMarks() {
    if (students.isEmpty) return 0;

    return totalMarks() / students.length;
  }

  @override
  void dispose() {
    nameController.dispose();
    marksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management System'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Student Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: marksController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Marks',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                String name = nameController.text.trim();
                int marks = int.tryParse(marksController.text.trim()) ?? -1;

                addStudent(
                  name: name,
                  marks: marks,
                );
              },
              child: const Text('Add Student'),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(
                  onPressed: showTopper,
                  child: const Text('Show Topper'),
                ),
                ElevatedButton(
                  onPressed: showFailedStudent,
                  child: const Text('Show Failed'),
                ),
                ElevatedButton(
                  onPressed: addDemoTopperUsingFactory,
                  child: const Text('Factory Constructor'),
                ),
                ElevatedButton(
                  onPressed: addFailedStudentUsingNamedConstructor,
                  child: const Text('Named Constructor'),
                ),
                ElevatedButton(
                  onPressed: showTeacher,
                  child: const Text('Inheritance'),
                ),
                ElevatedButton(
                  onPressed: adminLogin,
                  child: const Text('Interface'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Total Students: ${students.length} | Total Marks: ${totalMarks()}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Average Marks: ${averageMarks().toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                output,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: students.isEmpty
                  ? const Center(
                child: Text('No students added yet'),
              )
                  : ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  Student student = students[index];

                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text('${index + 1}'),
                      ),
                      title: Text(student.name),
                      subtitle: Text(
                        'Marks: ${student.marks}\nGrade: ${student.grade}',
                      ),
                      trailing: Text(
                        student.status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: student.isPassed
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Person {
  String name;

  Person(this.name);

  String introduce() {
    return 'I am $name';
  }
}

class Student extends Person implements Printable {
  int _marks;
  String _grade = '';

  Student({
    required String name,
    required int marks,
  })  : _marks = marks,
        super(name) {
    _grade = calculateGrade();
  }

  Student.failed({
    required String name,
  })  : _marks = 0,
        super(name) {
    _grade = calculateGrade();
  }

  factory Student.topper() {
    return Student(
      name: 'Topper Student',
      marks: 100,
    );
  }

  int get marks => _marks;

  set marks(int value) {
    if (value >= 0 && value <= 100) {
      _marks = value;
      _grade = calculateGrade();
    }
  }

  String get grade => _grade;

  bool get isPassed => _marks >= 50;

  String get status => isPassed ? 'Passed' : 'Failed';

  String calculateGrade() {
    if (_marks >= 80) {
      return 'A+';
    } else if (_marks >= 70) {
      return 'A';
    } else if (_marks >= 60) {
      return 'B';
    } else if (_marks >= 50) {
      return 'C';
    } else {
      return 'Fail';
    }
  }

  @override
  String introduce() {
    return 'Student Name: $name';
  }

  @override
  String printInfo() {
    return 'Name: $name, Marks: $_marks, Grade: $_grade';
  }
}

class Teacher extends Person {
  Teacher(String name) : super(name);

  @override
  String introduce() {
    return 'Teacher: $name teaches Flutter and Dart OOP';
  }
}

abstract class User {
  String login();
}

abstract class Printable {
  String printInfo();
}

class Admin implements User {
  @override
  String login() {
    return 'Admin Logged In using Interface';
  }
}