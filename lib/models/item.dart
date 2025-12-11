
import '../helpers/dbhelpers.dart';

class Item {
  int? id;
  String name;

  Item({this.id, required this.name});

  Map<String, dynamic> toMap() {
    return {
      Dbhelpers.itemColId: id,
      Dbhelpers.itemColName: name,
    };
  }

  Map<String, dynamic> toMapWithoutId() {
    return {
      Dbhelpers.itemColName: name,
    };
  }
}