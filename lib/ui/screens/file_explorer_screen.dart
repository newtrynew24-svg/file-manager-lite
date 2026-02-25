import 'package:flutter/material.dart';

import '../../constants/app_color.dart';
import '../../controllers/file_manager_controller.dart';
import '../../data/file_manager_service.dart';
import '../widgets/breadcrumbs_view.dart';
import '../widgets/explorer_title.dart';
import '../widgets/file_list_view.dart';

class FileExplorerScreen extends StatefulWidget {
  final String path;

  const FileExplorerScreen({super.key, required this.path});

  @override
  State<FileExplorerScreen> createState() => _FileExplorerScreenState();
}

class _FileExplorerScreenState extends State<FileExplorerScreen> {
  late final FileManagerController _controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = FileManagerController(currentPath: widget.path);
    if (widget.path == '/storage/emulated/0') {
      _checkPermissions();
    }
  }

  Future<void> _checkPermissions() async {
    final granted = await FileManagerService().requestStoragePermission();
    if (granted) {
      _controller.loadFiles();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _navigateToFolder(String newPath) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            FileExplorerScreen(path: newPath),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.05, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeOutCubic;
          var tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(position: offsetAnimation, child: child),
          );
        },
        transitionDuration: const Duration(milliseconds: 200),
        reverseTransitionDuration: const Duration(milliseconds: 100),
      ),
    ).then((_) => _controller.loadFiles());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListenableBuilder(
            listenable: _controller,
            builder: (context, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BreadcrumbsView(path: widget.path),
                  const SizedBox(height: 20),
                  ExplorerTitle(
                    path: widget.path,
                    onBack: () => Navigator.pop(context),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: FileListView(
                      controller: _controller,
                      onFolderTap: _navigateToFolder,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
