import 'dart:convert';
import 'package:http/http.dart' as http;
//Requête GET — Récupérer des données 
Future <List<dynamic>> fetchUsers() async {
  final uri = Uri.parse('https://jsonplaceholder.typicode.com/users');
  final response = await http.get(
    uri,
    headers: {
      'Content-Type':'application/json',
      'Accept': 'application/json',
    },
  );
  if(response.statusCode == 200){
    return jsonDecode(response.body);
  }else {
    throw Exception('Erreur : ${response.statusCode}');
  }
}


//2 Requête POST — Envoyer des données 
Future<Map<String, dynamic>> createUser(Map<String, dynamic> data)  async {
  final uri = Uri.parse('https://jsonplaceholder.typicode.com/users'); 
  final response = await http.post(
    uri,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode(data)
    );
    if (response.statusCode == 201){
      return jsonDecode(response.body);
    }else{
      throw Exception('Erreur : ${response.statusCode}');
    }
}


//Requête PUT — Modifier une ressource
Future<void> updateUser(int id, Map<String, dynamic> data) async {
  final uri = Uri.parse('https://jsonplaceholder.typicode.com/users/$id');

  final response = await http.put(
    uri,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode(data),
  );

  if (response.statusCode != 200) {
    throw Exception('Mise à jour échouée: ${response.statusCode}');
  }
}

//Requête DELETE — Supprimer une ressource 

Future<void> deleteUser(int id ) async{
  final uri = Uri.parse('https://jsonplaceholder.typicode.com/users/$id');
  final reponse = await http.delete(uri);

  if (reponse.statusCode != 200){
    throw Exception('Suppresion echouee : ${reponse.statusCode}');
  }
}



