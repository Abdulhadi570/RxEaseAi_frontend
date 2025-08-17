import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget profileButton;
  final VoidCallback onSearch;
  const CustomAppBar({super.key, required this.profileButton, required this.onSearch});

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF800000), Color(0xFF8B0000)],
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x4D800000),
              blurRadius: 32,
              offset: Offset(0, 8),
            ),
          ],
        ),
      ),
      title: const Text(
        'RxEaseAI',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: onSearch,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: profileButton,
        ),
      ],
      iconTheme: const IconThemeData(color: Colors.white),
    );
  }
}
