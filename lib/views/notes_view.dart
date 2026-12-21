import 'package:flutter/material.dart';
import 'package:nots_app/widgets/add_note_bottom.dart';
import 'package:nots_app/widgets/notes_view_body.dart';
//الملف اللي بيعرض الشاشة الرئيسية للملاحظات
class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(//ده الزر العائم اللي بيظهر عادة في أسفل الشاشة.
      
        onPressed: () {
          showModalBottomSheet(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            context: context,
            builder: (context) {
              return const AddNoteBottomSheet();
            },
          );
        },
        child: const Icon(Icons.add),
      ),
      body: NotesViewBody(),
    );
  }
}



