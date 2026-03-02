 
import 'package:flutter/material.dart'; 
import 'screens/users_list_screen.dart'; 
 
void main() => runApp(MyApp()); 

 
class MyApp extends StatelessWidget { 
  @override 
  Widget build(BuildContext context) { 
    return MaterialApp( 
      title: 'TP API REST',  
      home: UsersListScreen(), 
    ); 
  } 
} 