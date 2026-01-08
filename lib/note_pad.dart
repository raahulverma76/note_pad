import 'package:flutter/material.dart';
import 'package:note_pad/note_pad.dart';
import 'package:note_pad/db_help.dart';
import 'package:path/path.dart';

class NotePad extends StatefulWidget {
  const NotePad({super.key});

  @override
  State<NotePad> createState() => _NotePadState();



}
class _NotePadState extends State<NotePad> {

  TextEditingController titleControler = TextEditingController();
  TextEditingController descControler = TextEditingController();

  //void showAddNoteSheet() {
  List <Map<String , dynamic>> notes = [];
final DBHelper dbHelper =DBHelper.getInstance();

@override
void initState(){
  super.initState();
  loadNotes();
}


Future <void> loadNotes() async {
  final data = await dbHelper.fetchNotes();
  setState(() {
    notes = data ;
  });
}


  @override
  Widget build(BuildContext context) {
    DBHelper dbHelper = DBHelper.getInstance();
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xff694bf9),
        title:Center(
          child: Text("Notepad",
          style: TextStyle(color: Colors.amber,
              fontSize: 35),),
        ),),
          body: notes.isEmpty? const Center
            (child: Text("No notes yet!")):
              ListView.builder(
                  itemCount: notes.length,itemBuilder:(context, index) {
                    final note = notes[index];
                    return Card(
                    margin: const EdgeInsets.all(8),
                    child:ListTile(title: Text(note['n_title']??'',style: TextStyle(fontWeight:FontWeight.bold),),
                      subtitle: Text(
                        note['n_desc']! .length>40 ?
                        note['n_desc']!.substring(0,20) + "...." :note['n_desc']!, style: TextStyle(fontSize:20),),
                        trailing: Wrap(spacing: 12,
                      children: const [
                        Icon(Icons.edit,color :Colors.green),
                        Icon(Icons.delete,color :Colors.red),
                      ],
                    ),
                    )
                    );
                    },

              ),





          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.blueGrey.shade50, onPressed: ()
          {showModalBottomSheet(
            context:context , isScrollControlled: true,
            shape: const RoundedRectangleBorder(borderRadius:
            BorderRadius.vertical(top: Radius.circular(20)),),
            builder: (context) {
              return Padding(padding:EdgeInsets.only(
                bottom:MediaQuery.of(context).viewInsets.bottom,
                top: 16,left: 20,right: 16
              ),
                child:
                Column(mainAxisSize: MainAxisSize.min ,
                  children: [
                  TextField(controller:titleControler,
                  decoration: InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(),
                  ),),
                  const SizedBox(height: 20),
                  TextField(controller: descControler,
                    maxLines: 4,
                    decoration:InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                    ) ,),
                  const SizedBox(height: 20,),
                  ElevatedButton(onPressed:() async {
                    String title = titleControler.text.trim();
                    String desc = descControler.text.trim();
                    if (title.isNotEmpty && desc.isNotEmpty)
                    {
                      if(isEdit){
                        await dbHelper.updateNote(
                          note['n_id'],
                          title,
                          desc,
                        );
                      } else{
                        await dbHelper.insertNote(title, desc);
                      }
                      await loadNotes();
                      Navigator.pop(context);
                    setState(() {
                      notes.add({
                        'n_title': title,
                        'n_desc': desc,
                      });
                    });
                    await dbHelper.insertNote(title, desc);
                    await loadNotes();
                    titleControler.clear();
                    descControler.clear();
                    Navigator.pop(context);
                    }
                  },
            child: const Text("Save"),
                  ),SizedBox(height:50),

                ],
                ),
              );

            },
          );
          },
            child:Icon(Icons.add ,color: Colors.black,size: 40,)
            ,),









    );
  }
}
