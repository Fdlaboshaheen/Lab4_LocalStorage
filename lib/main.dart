// Lab 4: Student Management app that saves students in local storage.
// Run with: flutter run -d chrome
import 'package:localstorage/localstorage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';
import 'student_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();
  runApp(MyApp(storage: localStorage));
}

class MyApp extends StatelessWidget {
  /// Where students are saved, or null to keep them only in memory.
  final LocalStorage? storage;

  const MyApp({super.key, this.storage});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<StudentProvider>(
      create: (_) => StudentProvider(storage: storage),
      child: const MaterialApp(
        title: 'Student Management App',
        home: HomeScreen(),
      ),
    );
  }
}
