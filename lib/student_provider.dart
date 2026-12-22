import 'dart:convert';

import 'package:localstorage/localstorage.dart';
import 'package:material_ui/material_ui.dart';

import 'student_model.dart';

/// The ways the list can be sorted (Challenge 3).
enum SortOrder {
  added('Order added'),
  name('Name'),
  age('Age');

  const SortOrder(this.label);

  final String label;
}

/// Holds the students and saves every change to local storage.
///
/// Without a [storage], students live only in memory (Step 7).
class StudentProvider with ChangeNotifier {
  static const studentsKey = 'students';
  static const sortOrderKey = 'sortOrder';

  final LocalStorage? storage;
  List<Student> _students = [];
  SortOrder _sortOrder = SortOrder.added;

  StudentProvider({this.storage}) {
    _loadFromStorage();
  }

  SortOrder get sortOrder => _sortOrder;

  /// The students in the chosen order. The stored list keeps the order added.
  List<Student> get students {
    final sorted = [..._students];
    switch (_sortOrder) {
      case SortOrder.added:
        break;
      case SortOrder.name:
        sorted.sort((a, b) => _nameOf(a).compareTo(_nameOf(b)));
      case SortOrder.age:
        sorted.sort((a, b) => a.age.compareTo(b.age));
    }
    return sorted;
  }

  void addStudent(Student student) {
    _students.add(student);
    _saveStudents();
    notifyListeners();
  }

  void updateStudent(Student student) {
    final index = _students.indexWhere((element) => element.id == student.id);
    if (index != -1) {
      _students[index] = student;
      _saveStudents();
      notifyListeners();
    }
  }

  void deleteStudent(int id) {
    _students.removeWhere((student) => student.id == id);
    _saveStudents();
    notifyListeners();
  }

  void setSortOrder(SortOrder order) {
    _sortOrder = order;
    storage?.setItem(sortOrderKey, order.name);
    notifyListeners();
  }

  void _loadFromStorage() {
    final data = storage?.getItem(studentsKey);
    if (data != null) {
      _students = (jsonDecode(data) as List)
          .map((item) => Student.fromMap(item as Map<String, dynamic>))
          .toList();
    }
    _sortOrder =
        SortOrder.values.asNameMap()[storage?.getItem(sortOrderKey)] ??
        SortOrder.added;
  }

  void _saveStudents() {
    storage?.setItem(
      studentsKey,
      jsonEncode(_students.map((student) => student.toMap()).toList()),
    );
  }

  static String _nameOf(Student student) =>
      '${student.firstName} ${student.lastName}'.toLowerCase();
}
