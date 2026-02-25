import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/app_color.dart';

class BreadcrumbsView extends StatelessWidget {
  final String path;
  const BreadcrumbsView({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    List<String> pathParts = path.split('/').where((e) => e.isNotEmpty).toList();
    int rootIndex = pathParts.indexOf('0');
    bool isRoot = path == "/storage/emulated/0";

    // if (isRoot) {
    //   return Text('/', style: GoogleFonts.openSans(fontSize: 18, color: AppColor.fileColor));
    // }
    if (isRoot) {
      return Text(' ');
    }

    List<String> displayParts = [];
    if (rootIndex != -1) {
      displayParts.add("Internal memory");
      List<String> middleFolders = pathParts.sublist(rootIndex + 1, pathParts.length - 1);

      if (middleFolders.length > 1) {
        displayParts.add("...");
        displayParts.add(middleFolders.last);
      } else {
        displayParts.addAll(middleFolders);
      }
    }

    return SizedBox(
      width: double.infinity,
      child: Text(
        "${displayParts.join(' / ')} / ",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.openSans(fontSize: 18, color: AppColor.secondaryColor),
      ),
    );
  }
}