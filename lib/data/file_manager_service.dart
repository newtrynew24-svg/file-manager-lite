import 'dart:io';
import 'package:open_filex/open_filex.dart';
import 'package:permission_handler/permission_handler.dart';

class FileManagerService {
  Future<bool> requestStoragePermission() async {
    if (!await Permission.manageExternalStorage.isGranted) {
      final status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    } else {
      return true;
    }
  }

  Future<List<FileSystemEntity>> getFiles(String path) async {
    try {
      final dir = Directory(path);
      final List<FileSystemEntity> entities = await dir.list().toList();
      entities.sort((a, b) {
        return a.path.toLowerCase().compareTo(b.path.toLowerCase());
      });
      return entities;
    } catch (e) {
      throw Exception("Error loading files: $e");
    }
  }

  Future<void> deleteFile(FileSystemEntity file) async {
    if (file is Directory) {
      await file.delete(recursive: true);
    } else {
      await file.delete();
    }
  }

  Future<OpenResult> openFile(String filePath) async {
    return await OpenFilex.open(filePath);
  }
}
