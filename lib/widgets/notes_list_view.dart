import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nots_app/cubits/note_cubit.dart';
import 'package:nots_app/widgets/custom_note_item.dart';

//المسؤول عن بناء قائمة الملاحظات.
class NotesListView extends StatelessWidget {
  const NotesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets .symmetric(vertical: 16),
          child: ListView.builder(
            
            itemCount: state is NoteSuccess ? state.notes.length : 0,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: const NoteItem(),
              );
            },
          ),
        );
      },
    );
  }
}
