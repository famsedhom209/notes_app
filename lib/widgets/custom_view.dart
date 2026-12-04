import 'package:flutter/material.dart';
import 'package:nots_app/widgets/serche_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.title, required this.icon});
  final String title;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text('Notes App', style: TextStyle(fontSize: 24)),
        Spacer(),
        CustomSearchIcon(icon: icon),
      ],
    );
  }
}
