import 'dart:convert';

import 'package:afric/widgets/txt.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../model/notes.dart';
import 'add_edit_note.dart';

class HomeMain extends StatefulWidget {
  const HomeMain({super.key});

  @override
  State<HomeMain> createState() => _State();
}

class _State extends State<HomeMain> {

  List<Notes> notes = [];

  final box = GetStorage();

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Txt(title: 'Afric', size: 16, weight: FontWeight.w600),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if(notes.isEmpty)
                Expanded(
                  child: Center(
                    child: Column(
                      spacing: 4,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.speaker_notes_off_rounded, size: MediaQuery.of(context).size.width / 8),
                        Txt(title: 'No Notes Saved!', )
                      ],
                    ),
                  ),
                ),
              if(notes.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: notes.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final note = notes[index];
                      return Dismissible(
                          key: Key(note.id),
                          background: Card(
                            elevation: 5,
                            shadowColor: Colors.black38,
                            child: Container(
                                padding: const EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                    color: Colors.red,
                                    border: Border.all(
                                      color: Colors.red,
                                    ),
                                    borderRadius: BorderRadius.circular(5)),
                                child: const Align(
                                    alignment: Alignment.centerRight,
                                    child: Icon(Icons.delete_forever, color: Colors.white))),
                          ),
                          direction: DismissDirection.endToStart,
                          confirmDismiss: (DismissDirection direction) async {
                            return await showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  insetPadding: EdgeInsets.symmetric(horizontal: 16,vertical:  24),
                                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(4))),
                                  content: Wrap(
                                    runSpacing: 12,
                                    children: [
                                      Column(
                                        spacing: 8,
                                        children: [
                                          Txt(title: '  Sure to delete ?  ', size: 16),
                                          Row(
                                            spacing: 8,
                                            children: [
                                              Expanded(child: Container()),
                                              InkWell(
                                                onTap: () => Navigator.pop(context),
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 4,vertical:  8),
                                                  child: Txt(title: 'NO',size:  16,color: Colors.red),
                                                ),
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  Navigator.pop(context);
                                                  deleteNote(note.id);
                                                },
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 4,vertical:  8),
                                                  child: Txt(title: 'YES',size:  16,color: Colors.red),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          onDismissed: (v){
                            debugPrint(note.id.toString());
                          },
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => AddEditNote(note: note)),
                              ).then((v) {
                                setState(() {
                                  if (v != null) {
                                    bool reload = (v)['reload'];
                                    if (reload == true) {
                                      getData();
                                    }
                                  }
                                });
                              });
                            },
                            child: Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.green.withValues(alpha: .1)
                              ),
                              padding: EdgeInsets.all(8),
                              child: Column(
                                spacing: 4,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Txt(title: note.title, size: 16, weight: FontWeight.w600),
                                  Txt(title: note.description),
                                ],
                              ),
                            ),
                          ),
                      );
                    }
                  ),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(50)),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddEditNote()),
          ).then((v) {
            setState(() {
              if (v != null) {
                bool reload = (v)['reload'];
                if (reload == true) {
                  getData();
                }
              }
            });
          });
        },
        child: const Icon(Icons.add, size: 36, color: Colors.white),
      ),
    );
  }

  getData(){
    try{
      var js = box.read('notes');
      if(js != null){
        notes.clear();
        List<dynamic> j = jsonDecode(js);
        List<Notes> res = j.map((json) => Notes.fromJson(json)).toList();
        notes.addAll(res);
      }
    } catch (ex){
      debugPrint('error: $ex');
    }
    
    setState(() {});

  }

  deleteNote(id) {
    for(int i = 0;i < notes.length;i++){
      if(notes[i].id == id){
        notes.removeAt(i);
        break;
      }
    }
    box.write('notes', jsonEncode(notes));
    getData();
  }

}
