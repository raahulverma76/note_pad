

import 'package:sqflite/sqflite.dart';

class DBHelper {
  DBHelper._();

  static DBHelper getInsatnce() => DBHelper._();

  Database ? todoDb ;


Future<Database> initDB() async {
  if (todoDb != null)

  {
  return todoDb! ;
  }
  else
  {
  todoDb = await openDB();
  return todoDb! ;
  }

  }




  }
openDB();


insertDB();


deleteDB();


}