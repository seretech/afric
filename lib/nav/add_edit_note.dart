import 'dart:convert';

import '../widgets/edt.dart';
import '../widgets/txt.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../model/notes.dart';

class AddEditNote extends StatefulWidget {
  final Notes? note;
  const AddEditNote({super.key, this.note});

  @override
  State<AddEditNote> createState() => _State();
}

class _State extends State<AddEditNote> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  FocusNode titleFocus = FocusNode();
  FocusNode descriptionFocus = FocusNode();

  @override
  void initState() {
    if(widget.note != null){
      titleController.text = widget.note!.title;
      descriptionController.text = widget.note!.description;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.note == null ? 'Add Note' : 'Edit Note'),
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context, {'reload': true}),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  spacing: 12,
                  children: [
                    Edt(
                      controller: titleController,
                      focusNode: titleFocus,
                      hint: 'Enter Title',
                      title: 'Title',
                    ),
                    Edt(
                      controller: descriptionController,
                      focusNode: descriptionFocus,
                      hint: 'Enter Description',
                      title: 'Description',
                      lines: 5,
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => validateInputs(),
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  splashFactory: NoSplash.splashFactory,
                  backgroundColor: Colors.green,
                  minimumSize: Size.fromHeight(56),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.green, width: 0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Txt(
                  title: widget.note == null ? 'Save Note' : 'Update Note',
                  color: Colors.white,
                  size: 16,
                  weight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  validateInputs() {
    if (titleController.text.isEmpty) {
      titleFocus.requestFocus();
      return;
    }

    if (descriptionController.text.isEmpty) {
      descriptionFocus.requestFocus();
      return;
    }

    titleFocus.unfocus();
    descriptionFocus.unfocus();

    widget.note == null ? addNote() : editNote();

  }

  addNote() {
    final box = GetStorage();
    var js = box.read('notes');

    Notes n = Notes(
      DateTime.now().millisecondsSinceEpoch.toString(),
      titleController.text.trim(),
      descriptionController.text.trim(),
      DateTime.now().toString(),
      DateTime.now().toString(),
    );

    if (js != null) {
      List<dynamic> j = jsonDecode(js);
      List<Notes> res = j.map((json) => Notes.fromJson(json)).toList();
      res.add(n);
      box.write('notes', jsonEncode(res));
    } else {
      List<Notes> res = [];
      res.add(n);
      List<Map<String, dynamic>> js = res.map((data) => data.toJson()).toList();
      box.write('notes', jsonEncode(js));
    }
    toastMsg();
    Navigator.pop(context, {'reload': true});
  }

  editNote() {
    final box = GetStorage();
    var js = box.read('notes');

    try {
      if (js != null) {
        List<dynamic> j = jsonDecode(js);
        List<Notes> res = j.map((json) => Notes.fromJson(json)).toList();
        for (int i = 0; i < res.length; i++) {
          if (res[i].id == widget.note?.id) {
            res[i].title = titleController.text.trim();
            res[i].description = descriptionController.text.trim();
            res[i].dateUpdated = DateTime.now().toString();
            break;
          }
        }
        box.write('notes', jsonEncode(res));
      } else {
        Notes n = Notes(
          DateTime.now().millisecondsSinceEpoch.toString(),
          titleController.text.trim(),
          descriptionController.text.trim(),
          DateTime.now().toString(),
          DateTime.now().toString(),
        );
        List<Notes> res = [];
        res.add(n);
        List<Map<String, dynamic>> js = res.map((data) => data.toJson()).toList();
        box.write('notes', jsonEncode(js));
      }
      toastMsg();
      Navigator.pop(context, {'reload': true});

    } catch(ex){
      debugPrint(ex.toString());
    }

  }

  toastMsg(){
    if(!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Txt(color: Colors.white, weight: FontWeight.w500,title: widget.note == null ? 'Note Added Successfully!' : 'Note Updated Successfully!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

}
