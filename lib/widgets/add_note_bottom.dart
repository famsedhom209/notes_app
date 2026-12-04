import 'package:flutter/material.dart';
import 'package:nots_app/widgets/custom_botton.dart';
import 'package:nots_app/widgets/custom_text_field.dart';


class AddNoteBottomSheet extends StatelessWidget {
  const AddNoteBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 32),
            const CustomTextField(hint: 'Enter your Title', maxLines: 1),
            const SizedBox(height: 16),
            const CustomTextField(hint: 'Enter your content', maxLines: 5),
            
            const CustomButton(),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}