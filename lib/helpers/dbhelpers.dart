
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../../models/item.dart';

class Dbhelpers {
  static const String dbName = 'item.db';
  static const String tbName = 'itemList';
  static const int dbVersion = 1;

  static const String itemColId = 'id';
  static const String itemColName = 'itemName';

  static Future<Database> openDb() async {
    var path = join(await getDatabasesPath(), dbName);

    var createSql = '''
      CREATE TABLE IF NOT EXISTS $tbName (
        $itemColId INTEGER PRIMARY KEY AUTOINCREMENT,
        $itemColName TEXT
      )
    ''';

    return openDatabase(
      path,
      version: dbVersion,
      onCreate: (db, version) => db.execute(createSql),
    );
  }

  static Future<void> insertItem(Item item) async {
    var db = await openDb();
    await db.insert(tbName, item.toMapWithoutId());
    await db.close();
  }

  static Future<List<Map<String, dynamic>>> fetchTask() async {
    var db = await openDb();
    return db.query(tbName);
  }

  static Future<void> deleteItem(int id) async {
    var db = await openDb();
    await db.delete(
      tbName,
      where: '$itemColId = ?',
      whereArgs: [id],
    );
    await db.close();
  }

  static Future<void> updateItem(Item item) async {
  var db = await openDb();
  await db.update(
    tbName,
    item.toMapWithoutId(),
    where: '$itemColId = ?',
    whereArgs: [item.id],
  );
  await db.close();
}
}