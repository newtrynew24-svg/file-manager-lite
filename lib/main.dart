import 'package:file_manager/constants/app_color.dart';
import 'package:file_manager/ui/screens/file_manager_app.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: AppColor.scaffoldBackground),
      debugShowCheckedModeBanner: false,
      home: FileManagerApp(),
    );
  }
}
