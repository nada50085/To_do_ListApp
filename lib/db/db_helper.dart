import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DataBaseUser {

  static final DataBaseUser instance = DataBaseUser._internal();
  static Database? _database;

  DataBaseUser._internal();


  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {

    final path = join(await getDatabasesPath(), 'UserData.db');
  return await openDatabase(
  path,
  version: 3,
  onCreate: (db, version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        title TEXT,
        imagePath TEXT
      )
    ''');
  },
  onUpgrade: (db, oldVersion, newVersion) async {
    if (oldVersion < 3) {
      await db.execute("ALTER TABLE users ADD COLUMN title TEXT");
      await db.execute("ALTER TABLE users ADD COLUMN imagePath TEXT");
    }
  },
);


  }
  /////////////////////////////////////////////
  /////////////////////////////////////////////
  
  Future<int> insertUser(String username, String email, String password) async {
  final db = await database;
  int userId = await db.insert(
    'users',
    {
      'username': username,
      'email': email,
      'password': password,
    },
  );
  return userId; 
}

//  Login user and return user data (including id)
// checking email and password to login
  Future<Map<String, dynamic>?> loginUser(String email, String password) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (result.isNotEmpty) {
      return result.first; // يحتوي على id, username, email
    }
    return null;
  }
///////////////////////////////////////////////////////
/////////////////////////////////////////////////////
  //get User columns when Id=userId
  Future<Map<String, dynamic>?> getUserById(int userId) async {
  final db = await database;
  final result = await db.query(
    'users',
    where: 'id = ?',
    whereArgs: [userId],
  );
  return result.isNotEmpty ? result.first : null;
}

//الخاص ب title  ,image
Future<int> updateUserProfile(int userId, String title, String imagePath) async {
  final db = await database;
  return await db.update(
    'users',
    {
      'title': title,
      'imagePath': imagePath,
    },
    where: 'id = ?',
    whereArgs: [userId],
  );
}


  ////////////////////////////////////////////
  ////////////////////////////////////////////
  //  Check if email exists
  Future<bool> isEmailExists(String email) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    return result.isNotEmpty;
  }
  
  ////////////////////////////////////////////
  ////////////////////////////////////////////
  //  Insert task for specific user
  Future<int> insertTaskForUser(String taskname, int userId) async {
    final db = await database;
    return await db.insert(
      'doingList',
      {
        'taskname': taskname,
        'done': 0,
        'userId': userId, 
      },
    );
  }

  // Get tasks for specific user
  Future<List<Map<String, dynamic>>> getTasksForUser(int userId) async {
    final db = await database;
    return await db.query(
      'doingList',
      where: 'userId = ?',
      whereArgs: [userId],
    );
  }

 //  Update task status (Done or Undone))
  Future<int> updateTaskStatus(int id, int done) async {
    final db = await database;
    return await db.update(
      'doingList',
      {'done': done},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
/////////////////////////////////////////////////
////////////////////////////////////////////////
//Editing Task
  Future<int> updateTask(int id, String taskname) async {
    final db = await database;
    return await db.update(
      'doingList',
      {'taskname': taskname},
      where: 'id = ?',
      whereArgs: [id],
    );
  }


//Delete Task
  Future<int> deleteTask(int id) async {
    final db = await database;
    return await db.delete(
      'doingList',
      where: 'id = ?',
      whereArgs: [id],
    );
  }


////////////////////////////////////////////////////
///////////////////////////////////////////////////
 // DoneTasks
Future<int> getDoneTasksCount(int userId) async {
  final db = await database;
  final result = await db.rawQuery(
    'SELECT COUNT(*) as count FROM doingList WHERE done = 1 AND userId = ?',
    [userId],
  );
  return Sqflite.firstIntValue(result) ?? 0;
}

// UndoneTasks
Future<int> getUndoneTasksCount(int userId) async {
  final db = await database;
  final result = await db.rawQuery(
    'SELECT COUNT(*) as count FROM doingList WHERE done = 0 AND userId = ?',
    [userId],
  );
  return Sqflite.firstIntValue(result) ?? 0;
}
}
