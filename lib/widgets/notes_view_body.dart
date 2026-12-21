import 'package:flutter/material.dart';
import 'package:nots_app/widgets/custom_view.dart';
import 'package:nots_app/widgets/notes_list_view.dart';
//مسؤول عن ترتيب وعرض عناصر الشاشة.
class NotesViewBody extends StatelessWidget {
  const NotesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          SizedBox(height: 50),
          const CustomAppBar(title: 'Notes', icon: Icons.search),
          Expanded(
            child: const NotesListView(),
          ),
        ],
      ),
    );
  }
}


