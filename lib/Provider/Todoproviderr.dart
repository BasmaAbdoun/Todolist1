import 'package:flutter/material.dart';
import 'package:untitled7/Model/Todomodel.dart';
import 'package:untitled7/Service/Todoservices.dart';

class Todoprovider extends ChangeNotifier
{
  Todomodel?todomodel;
  Future fetchdata()async
  {
    todomodel = await TodoServicese.getdata();
    notifyListeners();
  }
 Future<void>addTask(String newtask)async
 {
   await TodoServicese.additem(newtask: newtask);
   todomodel?.result.add({"todo":newtask});
   todomodel?.Total+=1;
   notifyListeners();
 }
}