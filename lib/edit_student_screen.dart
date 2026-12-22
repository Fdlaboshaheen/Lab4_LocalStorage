import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'student_model.dart';
import 'student_provider.dart';

/// Edits [student], or adds a new one when it is null.
class EditStudentScreen extends StatefulWidget {
  final Student? student;

  const EditStudentScreen({super.key, this.student});

  @override
  State<EditStudentScreen> createState() => _EditStudentScreenState();
}

class _EditStudentScreenState extends State<EditStudentScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _majorController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final student = widget.student;
    if (student != null) {
      _firstNameController.text = student.firstName;
      _lastNameController.text = student.lastName;
      _ageController.text = student.age.toString();
      _majorController.text = student.major;
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _ageController.dispose();
    _majorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.student == null ? 'Add Student' : 'Edit Student'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _firstNameController,
              decoration: const InputDecoration(labelText: 'First Name'),
            ),
            TextField(
              controller: _lastNameController,
              decoration: const InputDecoration(labelText: 'Last Name'),
            ),
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Age'),
            ),
            TextField(
              controller: _majorController,
              decoration: const InputDecoration(labelText: 'Major'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveStudent,
              child: const Text('Save Student'),
            ),
          ],
        ),
      ),
    );
  }

  void _saveStudent() {
    // Challenge 2: tryParse returns null on bad input, where parse would throw.
    final age = int.tryParse(_ageController.text);
    if (age == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Age must be a number')));
      return;
    }

    final student = Student(
      id: widget.student?.id ?? DateTime.now().millisecondsSinceEpoch,
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      age: age,
      major: _majorController.text,
    );
    final provider = Provider.of<StudentProvider>(context, listen: false);
    if (widget.student == null) {
      provider.addStudent(student);
    } else {
      provider.updateStudent(student);
    }
    Navigator.pop(context);
  }
}
