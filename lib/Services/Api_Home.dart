import 'dart:convert';
import 'package:flutter_application/User.dart';
import 'package:flutter_application/User_name.dart';
import 'package:http/http.dart' as http;

class ApiHome {
  Future<List<User>> fetchUser() async {
    print('fetching user data...');
    const url = 'https://randomuser.me/api/?results=100';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final body = response.body;
    final json = jsonDecode(body);
    final userList = json['results'] as List<dynamic>;
    final transformedUsers = userList.map((e) {
      final name = Username(
        title: e['name']['title'],
        first: e['name']['first'],
        last: e['name']['last'],
      );

      final imail = e['email'];
      final thumbnail = e['picture']['thumbnail'];
      final phone = e['phone'];
      final nat = e['nat'];

      return User(
        username: name,
        email: imail,
        thumbnail: thumbnail,
        phone: phone,
        nat: nat,
      );
    }).toList();

    return transformedUsers;
  }
}
