import 'package:flutter/material.dart';
import 'package:pracdb/screens/pracdb_screen.dart';

void main() {
  runApp(PracDb());
}

class PracDb extends StatelessWidget {
  const PracDb({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: PracdbScreen(),debugShowCheckedModeBanner: false,);
  }
}
