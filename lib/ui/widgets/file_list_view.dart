import 'dart:io';

import 'package:flutter/material.dart';
import 'package:file_manager/controllers/file_manager_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../../constants/app_color.dart';
import 'file_list_item.dart';

class FileListView extends StatelessWidget {
  final FileManagerController controller;
  final Function(String) onFolderTap;

  const FileListView({
    super.key,
    required this.controller,
    required this.onFolderTap,
  });

  @override
  Widget build(BuildContext context) {
    if (controller.isLoading) {
      return Center(
        child: ColorFiltered(
          colorFilter: ColorFilter.mode(
              AppColor.primaryColor,
              BlendMode.srcIn
          ),
          child: Lottie.asset(
            'assets/animations/LOAD.json',
            width: 150,
            height: 150,
          ),
        ),
      );
    }

    if (controller.errorMessage != null) {
      return Center(
        child: Text(
          "Error: ${controller.errorMessage}",
          style: GoogleFonts.poppins(color: Colors.red, fontSize: 16),
        ),
      );
    }

    if (controller.files.isEmpty) {
      return Center(
        child: Text(
          "Folder is empty",
          style: GoogleFonts.poppins(
            color: AppColor.primaryColor,
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: controller.files.length,
      itemBuilder: (context, index) {
        final file = controller.files[index];
        return FileListItem(
          file: file,
          fileSize: controller.getFileInfo(file),
          onTap: () async {
            if (file is Directory) {
              onFolderTap(file.path);
            } else {
              final error = await controller.openFile(file.path);
              if (error != null && context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(error)));
              }
            }
          },
          onDelete: () => controller.deleteFile(file),
        );
      },
    );
  }
}
