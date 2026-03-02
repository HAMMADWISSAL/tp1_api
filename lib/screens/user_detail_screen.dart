import 'package:flutter/material.dart';
import '../models/emoji.dart';

class UserDetailScreen extends StatelessWidget {
  final Emoji user;
  const UserDetailScreen({required this.user});
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar(title: Text(user.name)), 
      body: Padding( 
        padding: EdgeInsets.all(16), 
        child: Column( 
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [ 
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Text(
                  user.emojiChar,
                  style: TextStyle(fontSize: 40),
                ),
              ),
            ),
            SizedBox(height: 24), 
            _infoTile(Icons.person, 'Nom', user.name),
            _infoTile(Icons.category, 'Catégorie', user.category),
            _infoTile(Icons.group, 'Groupe', user.group),
            _infoTile(Icons.code, 'HTML codes', user.htmlCode.join(', ')),
            
          ], 
        ), 
      ), 
    ); 
  } 
 
  Widget _infoTile(IconData icon, String label, String value) { 
    return ListTile( 
      leading: Icon(icon, color: Colors.blue), 
      title: Text(label, style: TextStyle(fontWeight: FontWeight.bold)), 
      subtitle: Text(value), 
         ); 
  } 
} 