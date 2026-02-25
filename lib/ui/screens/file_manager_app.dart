import 'package:file_manager/ui/screens/file_explorer_screen.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';



class FileManagerApp extends StatefulWidget {
  const FileManagerApp({super.key});

  @override
  State<FileManagerApp> createState() => _FileManagerAppState();
}

class _FileManagerAppState extends State<FileManagerApp> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _requestPermission();
  }

  Future<void> _requestPermission() async {
    if(!await Permission.manageExternalStorage.isGranted) {
      await Permission.manageExternalStorage.request();
      setState(() {

      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FileExplorerScreen(path: '/storage/emulated/0');
  }
}
