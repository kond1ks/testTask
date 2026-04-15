import 'package:flutter/widgets.dart';
import 'package:test_task_app/app/app.dart';
export 'package:test_task_app/app/app.dart' show MyApp;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}
