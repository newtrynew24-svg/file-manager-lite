import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/app_color.dart';

class FileListItem extends StatelessWidget {
  final FileSystemEntity file;
  final String? fileSize;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const FileListItem({
    super.key,
    required this.file,
    required this.onTap,
    required this.onDelete,
    this.fileSize,
  });

  @override
  Widget build(BuildContext context) {
    final name = file.path.split('/').last;
    final isDirectory = file is Directory;

    return GestureDetector(
      onLongPressStart: (details) =>
          _showContextMenu(context, details.globalPosition),
      child: Column(
        children: [
          const SizedBox(height: 4),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: isDirectory
                ? Icon(Icons.folder, color: AppColor.fileColor, size: 41)
                : _getFileIcon(name),
            title: Text(
              name,
              style: GoogleFonts.openSans(
                color: AppColor.primaryColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: isDirectory || fileSize == null
                ? null
                : Text(
                    fileSize!,
                    style: GoogleFonts.openSans(
                      fontSize: 14,
                      color: AppColor.secondaryColor,
                    ),
                  ),
            trailing: isDirectory
                ? const Icon(Icons.arrow_forward_ios, size: 16)
                : null,
            onTap: onTap,
          ),
          Container(
            height: 1,
            margin: const EdgeInsets.only(left: 55),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColor.separatorStart,
                  AppColor.separatorStart.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showContextMenu(BuildContext context, Offset position) {
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy,
        position.dx,
        position.dy,
      ),
      items: [
        const PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, color: Colors.grey),
              SizedBox(width: 8),
              Text('Delete'),
            ],
          ),
        ),
      ],
    ).then((value) {
      if (value == 'delete') {
        onDelete();
      }
    });
  }

  Widget _getFileIcon(String fileName) {
    String ext = fileName.split('.').last.toLowerCase();
    IconData icon = Icons.help_center;
    if (['jpg', 'jpeg', 'png', 'gif'].contains(ext))
      icon = Icons.image;
    else if (ext == 'pdf')
      icon = Icons.picture_as_pdf;
    else if (['txt', 'doc', 'docx'].contains(ext))
      icon = Icons.description;

    return Icon(icon, size: 41, color: AppColor.fileColor);
  }
}
