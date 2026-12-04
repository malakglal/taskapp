import 'package:flutter/widgets.dart';
import 'package:taskapp/Models/todomodel.dart';
import 'package:taskapp/Service/todoservice.dart';
import 'package:provider/provider.dart';
class Providerr extends ChangeNotifier {

   Todomodel?todomodel;

  Future<void>todoallprovider()async{
          try{
               
                todomodel=await Todoservice.tododata(); 
              notifyListeners();

          }catch(o){
          throw Exception(o.toString());
   }}

  //add 

  Future<void>addprovider(String title)async{
          await Todoservice.addtask(title);
          await todoallprovider();
          notifyListeners();
  }


  //delete 
  Future<void>deleteprovider(int id)async{
    await Todoservice.deletetask(id);
    await  todoallprovider();
          notifyListeners();
  }

  //Update 

 Future<void>updateprovider(int id,String title)async{
    await Todoservice.updatetask(id,title);
    await  todoallprovider();
          notifyListeners();
  }
  
}