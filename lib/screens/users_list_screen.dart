import 'package:flutter/material.dart';
import '../models/emoji.dart';
import '../services/api_service.dart'; 
import 'user_detail_screen.dart';


class UsersListScreen extends StatefulWidget {
  @override 
  State<UsersListScreen> createState() => _UsersListScreenState();
}


class _UsersListScreenState extends State<UsersListScreen>{
  final _api = ApiService();
  List<Emoji> _users = [];
  bool _loading = true ;
  String? _error ;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final users = await _api.getUsers();
      setState(() {
        _users = users;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text('Utilisateurs (${_users.length})'),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Add not supported when using Emojihub (read-only)')),
        );
      },
      child: Icon(Icons.add),
    ),
    body: _buildBody(),
  );
}

Widget _buildBody() {
  if (_loading) {
    return Center(child: CircularProgressIndicator());
  }

  if (_error != null) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error, color: Colors.red, size: 48),
          SizedBox(height: 10),
          Text(_error!),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: _load,
            child: Text('Ressayer'),
          ),
        ],
      ),
    );
  }

  return RefreshIndicator(
    onRefresh: _load,
    child: ListView.builder(
      itemCount: _users.length,
      itemBuilder: (ctx, i) {
        final u = _users[i];

        return Card(
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                u.emojiChar,
                style: TextStyle(fontSize: 24),
              ),
            ),
            title: Text(
              u.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(u.group.isNotEmpty ? u.group : u.category),
            trailing: Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => UserDetailScreen(user: u),
              ),
            ),
          ),
        );
      },
    ),
  );
}
}