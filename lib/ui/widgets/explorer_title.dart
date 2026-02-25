import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/app_color.dart';

class ExplorerTitle extends StatelessWidget {

  final String path;
  final VoidCallback onBack;

  const ExplorerTitle({
    super.key,
    required this.path,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final title = path.split('/').last == '0'
        ? 'Internal memory'
        : path.split('/').last;
    final isRoot = path == "/storage/emulated/0";
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isRoot)
          GestureDetector(
            onTap: onBack,
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(
                Icons.arrow_back_ios_new_outlined,
                color: AppColor.secondaryColor,
              ),
            ),
          ),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: false,
            style: GoogleFonts.openSans(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColor.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
