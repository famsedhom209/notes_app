import 'package:flutter/material.dart';
import 'package:nots_app/widgets/serche_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [const Text('Notes App', style: TextStyle(fontSize: 24)),
      Spacer(),
      CustomSearchIcon()
      ],
    );
  }
}


