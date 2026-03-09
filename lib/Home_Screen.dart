import 'package:flutter/material.dart';
import 'package:flutter_application/Services/Api_Home.dart';
import 'package:flutter_application/User.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<User> users = [];

  @override
  void initState() {
    super.initState();
    fetchUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Res api call'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          final email = user.email;
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(user.thumbnail ?? ''),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${user.username?.title} ${user.username?.first} ${user.username?.last}", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
                Text(user.email ?? 'No email available', style: TextStyle(fontSize: 10),),
                Text("Phone : " + (user.phone ?? 'No phone available'), style: TextStyle(fontSize: 10),),
                Text("Nationality : " + (user.nat ?? 'No nationality available'), style: TextStyle(fontSize: 10),),
              ],
            )
          );
        },
      ),
    );
  }

  Future<void> fetchUser() async {
  final respons = await ApiHome().fetchUser();
  setState(() {
    users = respons;
  });
  
}
}

// void fetchUser() async {
//   print('fetching user data...');
//   const url = 'https://randomuser.me/api/?results=100';
//   final uri = Uri.parse(url);
//   final response = await http.get(uri);
//   final body = response.body;
//   final json = jsonDecode(body);
//   final userList = json['results'] as List<dynamic>;
//   final transformedUsers = userList.map((e){

//     final name = Username(
//       title: e['name']['title'],
//       first: e['name']['first'],
//       last: e['name']['last'],
//     );

//     final imail = e['email'];
//     final thumbnail = e['picture']['thumbnail'];
//     final phone = e['phone'];
//     final nat = e['nat'];
    
//     return User(
//       username: name,
//       email: imail,
//       thumbnail: thumbnail,
//       phone: phone,
//       nat: nat,
//     );
//   }).toList();

//   setState(() {
//     users = transformedUsers;
//   });

//   print("fetch user complete");
// }
// }