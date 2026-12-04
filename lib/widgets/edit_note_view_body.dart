import 'package:flutter/material.dart';
import 'package:nots_app/widgets/custom_view.dart';

class EditNoteViewBody extends StatelessWidget {
  const EditNoteViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 50),
          const CustomAppBar(title: 'Edit Note', icon: Icons.check),
        ],
      ),
    );
  }
}