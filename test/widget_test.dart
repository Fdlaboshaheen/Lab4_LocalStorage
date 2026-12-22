import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:localstorage/localstorage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:student_manager/main.dart';
import 'package:student_manager/student_provider.dart';

/// Keeps items in a map instead of the browser's local storage.
class FakeStorage implements LocalStorage {
  final Map<String, String> items = {};

  @override
  int get length => items.length;

  @override
  String? key(int index) => items.keys.elementAt(index);

  @override
  String? getItem(String key) => items[key];

  @override
  void removeItem(String key) => items.remove(key);

  @override
  void setItem(String key, String value) => items[key] = value;

  @override
  void clear() => items.clear();
}

/// Starts the app from scratch, like a page refresh.
Future<void> startApp(WidgetTester tester, LocalStorage? storage) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(MyApp(storage: storage));
}

Future<void> fillAndSave(
  WidgetTester tester,
  String first,
  String last,
  String age,
  String major,
) async {
  final fields = find.byType(TextField);
  await tester.enterText(fields.at(0), first);
  await tester.enterText(fields.at(1), last);
  await tester.enterText(fields.at(2), age);
  await tester.enterText(fields.at(3), major);
  await tester.tap(find.text('Save Student'));
  await tester.pumpAndSettle();
}

Future<void> addStudent(
  WidgetTester tester,
  String first,
  String last,
  String age,
  String major,
) async {
  await tester.tap(find.byTooltip('Add Student'));
  await tester.pumpAndSettle();
  await fillAndSave(tester, first, last, age, major);
}

Future<void> sortBy(WidgetTester tester, String label) async {
  await tester.tap(find.byTooltip('Sort by'));
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(CheckedPopupMenuItem<SortOrder>, label));
  await tester.pumpAndSettle();
}

List<String> namesOnScreen(WidgetTester tester) => tester
    .widgetList<ListTile>(
      find.descendant(
        of: find.byType(ListView),
        matching: find.byType(ListTile),
      ),
    )
    .map((tile) => (tile.title! as Text).data!)
    .toList();

/// Three students, saved the way the app saves them.
FakeStorage storageWithStudents() => FakeStorage()
  ..setItem(
    StudentProvider.studentsKey,
    jsonEncode([
      for (final (id, first, last, age) in [
        (1, 'Omar', 'Saleh', 20),
        (2, 'Lina', 'Haddad', 22),
        (3, 'Maya', 'Cohen', 21),
      ])
        {
          'id': id,
          'firstName': first,
          'lastName': last,
          'age': age,
          'major': 'Math',
        },
    ]),
  );

void main() {
  testWidgets('Step 7: without storage, a refresh loses the students', (
    tester,
  ) async {
    await startApp(tester, null);
    await addStudent(tester, 'Lina', 'Haddad', '20', 'Biology');
    expect(find.text('Lina Haddad'), findsOneWidget);

    await startApp(tester, null);
    expect(find.text('Lina Haddad'), findsNothing);
  });

  testWidgets('Step 8: an added student survives a refresh', (tester) async {
    final storage = FakeStorage();
    await startApp(tester, storage);
    await addStudent(tester, 'Lina', 'Haddad', '20', 'Biology');

    await startApp(tester, storage);
    expect(find.text('Lina Haddad'), findsOneWidget);
    expect(find.text('Age: 20 - Major: Biology'), findsOneWidget);
  });

  testWidgets('Step 8: an edited student survives a refresh', (tester) async {
    final storage = storageWithStudents();
    await startApp(tester, storage);
    await tester.tap(find.text('Omar Saleh'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Student'), findsOneWidget);
    await fillAndSave(tester, 'Omar', 'Saleh', '30', 'Physics');

    await startApp(tester, storage);
    expect(find.text('Age: 30 - Major: Physics'), findsOneWidget);
    expect(namesOnScreen(tester), hasLength(3));
  });

  testWidgets('Challenge 1: a swiped student stays deleted', (tester) async {
    final storage = storageWithStudents();
    await startApp(tester, storage);
    await tester.drag(find.text('Lina Haddad'), const Offset(600, 0));
    await tester.pumpAndSettle();
    expect(namesOnScreen(tester), ['Omar Saleh', 'Maya Cohen']);

    await startApp(tester, storage);
    expect(namesOnScreen(tester), ['Omar Saleh', 'Maya Cohen']);
  });

  testWidgets('Challenge 2: a bad age shows a SnackBar and saves nothing', (
    tester,
  ) async {
    final storage = FakeStorage();
    await startApp(tester, storage);
    await addStudent(tester, 'Lina', 'Haddad', 'twenty', 'Biology');
    expect(find.text('Age must be a number'), findsOneWidget);
    expect(find.text('Save Student'), findsOneWidget);
    expect(storage.items, isEmpty);
  });

  testWidgets('Challenge 3: the sort order is applied and remembered', (
    tester,
  ) async {
    final storage = storageWithStudents();
    await startApp(tester, storage);
    expect(namesOnScreen(tester), ['Omar Saleh', 'Lina Haddad', 'Maya Cohen']);

    await sortBy(tester, 'Name');
    expect(namesOnScreen(tester), ['Lina Haddad', 'Maya Cohen', 'Omar Saleh']);

    await sortBy(tester, 'Age');
    const byAge = ['Omar Saleh', 'Maya Cohen', 'Lina Haddad'];
    expect(namesOnScreen(tester), byAge);

    await startApp(tester, storage);
    expect(namesOnScreen(tester), byAge);
  });
}
