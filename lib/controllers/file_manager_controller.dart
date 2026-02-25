import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import '../data/file_manager_service.dart';

class FileManagerController extends ChangeNotifier {
  final FileManagerService _service;
  final String currentPath;

  List<FileSystemEntity> files = [];
  bool isLoading = false;
  bool _isDisposed = false;
  String? errorMessage;

  @override
  void notifyListeners() {
    if(!_isDisposed) {
      super.notifyListeners();
    }
  }

  FileManagerController({
    required this.currentPath,
    FileManagerService? service,
  }) : _service = service ?? FileManagerService() {
    loadFiles();
  }

  Future<void> loadFiles() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      files = await _service.getFiles(currentPath);
    } catch (e) {
      if (e.toString().contains("Permission denied")) {
        errorMessage = "Permission denied";
      } else {
        errorMessage = "Unknown error";
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteFile(FileSystemEntity file) async {
    try {
      await _service.deleteFile(file);
      loadFiles();
    } catch (e) {
      errorMessage = "Failed to delete: $e";
      notifyListeners();
    }
  }

  Future<String?> openFile(String path) async {
    final result = await _service.openFile(path);
    if(result.type != ResultType.done) {
      return "Cannot open file: ${result.message}";
    }
    return null;
  }

  String getFileInfo(FileSystemEntity file) {
    try {
      if(file is File) {
        final bytes = file.lengthSync();
        return '${(bytes / 1024).toStringAsFixed(1)} KB';
      }
      return '';
    } catch (e) {
      return '---';
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _isDisposed = true;
    super.dispose();
  }

}
