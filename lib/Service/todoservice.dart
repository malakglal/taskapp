import 'package:dio/dio.dart';
import 'package:taskapp/Models/todomodel.dart';
class Todoservice
 {
   static Dio dio=Dio();

  static Future<Todomodel>tododata()async
  {
   try{
      Response response =await dio.get("https://mytodoapi.runasp.net/api/TodoItems/");
         return Todomodel.fromJson(response.data);
   }catch(o){
          throw Exception(o.toString());
   }
  }


       //add

      static Future<void>addtask(String title)async{
           try{
               Response r=await dio.post('https://mytodoapi.runasp.net/api/TodoItems/',data:{
                    "title":title
              });
              print(r.data);
           }catch(o){
          throw Exception(o.toString());
   }
          

      }

 

   //delete 
   static Future<void>deletetask(int id)async{
    try{
      Response r=await dio.delete("https://mytodoapi.runasp.net/api/TodoItems/$id");

    }catch(o){
          throw Exception(o.toString());
   }
   }


     //Update 

       static Future<void>updatetask(int id,String title)async{
    try{
      Response r=await dio.put("https://mytodoapi.runasp.net/api/TodoItems/$id",data:{
        "title":title,
      });

    }catch(o){
          throw Exception(o.toString());
   }
   }

 }