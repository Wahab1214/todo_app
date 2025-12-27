import 'package:sqflite/sqflite.dart' as sql;
class SQLHelper{
      static Future<void> createTable(sql.Database database) async{
        await database.execute("""CREATE TABLE tasks(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        taskName TEXT,
        taskDesc TEXT,
        createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
      )""");
      }

static Future<sql.Database> db() async {
        return sql.openDatabase(
      'todo.db',
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTable(database);
      });
}
static Future<int> addNewTask(String taskName, String taskDesc) async {
  final db = await SQLHelper.db();
  final data = {'taskName': taskName, 'taskDesc': taskDesc};
  final id = await db.insert('tasks', data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace);
  return id;
}
static Future<List<Map<String, dynamic>>> getAllTasks() async {
  final db = await SQLHelper.db();
  return db.query('tasks', orderBy: "id");
}
static Future<int> updateTask(int id, String taskName, String taskDesc) async {
  final db = await SQLHelper.db();
  final data = {
    'taskName': taskName,
    'taskDesc': taskDesc,
    'createdAt': DateTime.now().toString()
  };
  final result =
      await db.update('tasks', data, where: "id = ?", whereArgs: [id]);
  return result;
}
static Future<void> deleteTask(int id) async {
  final db = await SQLHelper.db();
  try {
    await db.delete("tasks", where: "id = ?", whereArgs: [id]);
  } catch (err) {
    print("Something went wrong when deleting an item: $err");
  }
}
}

