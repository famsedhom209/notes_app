
//مسؤول عن حقول إدخال البيانات والتعامل معاها
import 'package:flutter/material.dart';
import 'package:nots_app/widgets/custom_botton.dart';
import 'package:nots_app/widgets/custom_text_field.dart';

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
