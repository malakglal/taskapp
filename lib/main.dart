 import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskapp/Provider/Providerr.dart';
import 'package:taskapp/Screens/TaskScreen.dart';
void main() {
 //ll
  runApp(
      ChangeNotifierProvider(create: 
       (context)=>Providerr(),
       child: MyApp() ,
      )
    
     );
}

 class MyApp extends StatelessWidget {
    MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
            debugShowCheckedModeBanner: false,
            home:Taskscreen()

    );
  }
}
