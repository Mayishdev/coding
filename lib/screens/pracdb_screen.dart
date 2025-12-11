import 'package:flutter/material.dart';
import 'package:pracdb/helpers/dbhelpers.dart';
import 'package:pracdb/models/item.dart';

class PracdbScreen extends StatefulWidget {
  const PracdbScreen({super.key});

  @override
  State<PracdbScreen> createState() => _PracdbScreenState();
}

class _PracdbScreenState extends State<PracdbScreen> {

  final TextEditingController txtCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Item List")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: txtCtrl,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Enter Item",
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () async {
                    if (txtCtrl.text.isNotEmpty) {
                      await Dbhelpers.insertItem(
                        Item(name: txtCtrl.text),
                      );
                      txtCtrl.clear();
                      setState(() {});
                    }
                  },
                  child: Text("Add"),
                )
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: Dbhelpers.fetchTask(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text("No items yet"));
                }

                var items = snapshot.data!;

                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    var item = items[index];

                    return Card(
                      child: ListTile(
                        title: Text(item[Dbhelpers.itemColName]),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            TextEditingController editCtrl =
                                TextEditingController(
                                    text: item[Dbhelpers.itemColName]);
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: Text("Edit Item"),
                                content: TextField(
                                  controller: editCtrl,
                                  decoration: InputDecoration(
                                      border: OutlineInputBorder()),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context),
                                    child: Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      await Dbhelpers.updateItem(
                                        Item(
                                          id: item[Dbhelpers.itemColId],
                                          name: editCtrl.text,
                                        ),
                                      );
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    child: Text("Save"),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                            IconButton(
                              icon: Icon(Icons.delete),
                              onPressed: () async {
                                await Dbhelpers.deleteItem(
                                    item[Dbhelpers.itemColId]);
                                setState(() {});
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
