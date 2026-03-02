import 'dart:convert'; 
import 'package:http/http.dart' as http; 
import '../models/emoji.dart'; 
 
class ApiService { 
  static const _base = 'https://emojihub.yurace.pro/api/all'; 

  Future<List<Emoji>> getUsers() async { 
    final response = await http.get(Uri.parse('$_base')); 
    if (response.statusCode == 200) { 
      final List data = jsonDecode(response.body); 
      return data.map((u) => Emoji.fromJson(u)).toList(); 
    } 
    throw Exception('Erreur ${response.statusCode}'); 
  } 
 

  Future<Emoji> getUserById(int id) async {
    throw UnsupportedError('getUserById is not supported by Emojihub (no per-id endpoint)');
  }
 

  Future<Emoji> createUser(Emoji user) async {
    throw UnsupportedError('createUser is not supported by Emojihub (no POST endpoint)');
  }
} 