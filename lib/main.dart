import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled7/Provider/Todoproviderr.dart';
import 'Screens/Todoscreen.dart';
import 'Widget/Todowidget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Todoprovider(),
      child: MaterialApp(
        title: 'Flutter Demo',

        home: TasksScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
