import 'package:flutter/material.dart';
import 'package:nots_app/widgets/custom_botton.dart';
import 'package:nots_app/widgets/custom_text_field.dart';
//مسؤول عن شكل النافذة والمسافات والتمرير.
class AddNoteBottomSheet extends StatelessWidget {
  const AddNoteBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SingleChildScrollView(child: AddNoteForm()),
    );
  }
}
//مسؤول عن حقول إدخال البيانات والتعامل معاها
class AddNoteForm extends StatefulWidget {
  const AddNoteForm({super.key});

  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}
 class _AddNoteFormState extends State<AddNoteForm> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode =AutovalidateMode.disabled;
   //بنجهز متغيرين علشان نخزن فيهم البيانات اللي المستخدم هيكتبها.
  String? title,subtitle;
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: autovalidateMode,
      child: Column(
        children: [
          const SizedBox(height: 32),
           CustomTextField(
            onSaved: (value){
              title = value;
            },
            hint: 'Enter your Title', maxLines: 1),
          const SizedBox(height: 16),
           CustomTextField(
            onSaved: (value){
              subtitle = value;
            },
            hint: 'Enter your content', maxLines: 5),
      
          const CustomButton(),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}
