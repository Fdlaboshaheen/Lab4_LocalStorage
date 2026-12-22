import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'edit_student_screen.dart';
import 'student_model.dart';
import 'student_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StudentProvider>(
      builder: (context, provider, child) {
        final students = provider.students;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Student List'),
            actions: [
              // Challenge 3: choose the sort order.
              PopupMenuButton<SortOrder>(
                icon: const Icon(Icons.sort),
                tooltip: 'Sort by',
                initialValue: provider.sortOrder,
                onSelected: provider.setSortOrder,
                itemBuilder: (context) => [
                  for (final order in SortOrder.values)
                    CheckedPopupMenuItem(
                      value: order,
                      checked: order == provider.sortOrder,
                      child: Text(order.label),
                    ),
                ],
              ),
            ],
          ),
          body: ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              // Challenge 1: swipe a student away to delete it.
              return Dismissible(
                key: ValueKey(student.id),
                onDismissed: (_) => provider.deleteStudent(student.id!),
                background: Container(color: Colors.red),
                child: ListTile(
                  title: Text('${student.firstName} ${student.lastName}'),
                  subtitle: Text(
                    'Age: ${student.age} - Major: ${student.major}',
                  ),
                  onTap: () => _openEditScreen(context, student),
                ),
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _openEditScreen(context),
            tooltip: 'Add Student',
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  void _openEditScreen(BuildContext context, [Student? student]) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => EditStudentScreen(student: student),
      ),
    );
  }
}
