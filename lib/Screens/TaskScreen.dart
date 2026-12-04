import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:taskapp/Provider/Providerr.dart';

 
     class Taskscreen extends StatelessWidget {
    Taskscreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController h=TextEditingController();
    return Consumer<Providerr>(builder: 
    (builder,provider,child){
      final k=provider.todomodel?.todoList;
      if(k==null){
        provider.todoallprovider();
      }
      return Scaffold(
             appBar: AppBar(
              backgroundColor: const Color.fromARGB(255, 98, 171, 202),
        title: Center(child: Text("ToDayDo")),
             ),
              
        body: 
        ListView.builder(
          
        itemCount: provider.todomodel?.todoList.length ?? 0,
        itemBuilder: (context, index) {
          return Card(
          elevation: 60,
        child:   ListTile(
            title: Text(
              provider.todomodel?.todoList[index]['title']??"",
            ),
            subtitle:Text(
              provider.todomodel?.todoList[index]['description']??"",
            ), 
              trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                children: [
                   IconButton(onPressed: ()
                  { 
                    h.text=provider.todomodel!.todoList[index]['title'];

                    showDialog(context: context,
                     builder: (context){
                      return AlertDialog(
                         content: Column(
                         mainAxisSize: MainAxisSize.min,
                         children: [
                          TextFormField(
                            controller: h,
                            decoration: InputDecoration(
                              hintText: "Enter title to update",
                              border: OutlineInputBorder(),
                            ),
                          ),
                          ElevatedButton(onPressed: ()async{
                              await provider.updateprovider(
                    provider.todomodel!.todoList[index]['id'],
                    h.text,
                                   );

                           Navigator.pop(context);
                          }
                          , child: Text("Update"))
                         ],
                         ),
                           icon: Icon(Icons.edit, color: Colors.amber),
                      );
                     }
                    
                    );
                  }
                  
                  , icon: Icon(Icons.edit,color: Colors.amber,)
                  ),
                    IconButton(onPressed: ()
                  {
                    provider.deleteprovider(
                      provider.todomodel!.todoList[index]['id']

                    );
                  }
                  
                  , icon: Icon(Icons.delete,color: Colors.red,)
                  ),
                ],
              ),
          )
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        
        onPressed: (){
          showDialog(context: context,
           builder: (context){
             return AlertDialog(
              title: Text("Add Task"),
              content: TextFormField(
                controller: h,
                decoration: InputDecoration(
                  hintText: "Enter Task",
                  border: OutlineInputBorder()
                ),
              ),
              actions: [
                ElevatedButton(onPressed: ()async{
                 await provider.addprovider(
                    h.text
                  );
                }
                , child:Text("Save"),
                )
                
              ],
             );
           }
          );
        },
       child: Icon(Icons.add),
      
      ),
    

      );
    }
    );
  }
}