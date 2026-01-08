import 'dart:io';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class DBHelper{
  DBHelper._();

  static DBHelper getInstance() => DBHelper._();


Database ? mDb;

Future<Database>initDB() async {
  if (mDb != null) {
    return mDb!;
  }
  else {
    mDb =await openDB() ;
    return mDb!;
  }
}

Future<Database> openDB() async {
 Directory appDocDir = await getApplicationDocumentsDirectory();

 String dbPath = join(appDocDir.path, "notesDB.db");

 return  await  openDatabase(
   dbPath,
   version: 1,
   onCreate: (db , version)
   {
   db.execute(
        "create table note(n_id integer primary key autoincrement, "
            "n_title text , n_desc text , n_created_at text)");
 },
 );
}
Future<int> insertNote(String title , String desc ) async
{
  final db = await initDB();
  return await db.insert("note", {
    "n_title" : title ,
    "n_desc"  :  desc ,
    "n_created_at" : DateTime.now().toString(),
  });
}
  // ✅ NEW CODE: Fetch all notes,
  Future<List<Map<String, dynamic>>> fetchNotes() async {
    final db = await initDB();
      return await db.query("note", orderBy: "n_id DESC");
  }
Future<void> updateNote(int id ,String title , String desc)
  async {
 final database = await initDB();
 await  database.update('note',
    {'n_title' : title ,'n_desc' : desc },
    where:  'n_id = ?' ,
    whereArgs : [id],
    );
  }




  // ✅ Optional: delete note
  Future<int> deleteNote(int id) async {
    final db = await initDB();
    return await db.delete("note", where: "n_id = ?",
        whereArgs: [id]);

  }
}





