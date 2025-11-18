import 'package:flutter/material.dart';
import 'package:homescreen/detailsPage.dart';
import 'package:homescreen/userService.dart';


class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  late Future<List<User>> futureUsers;

  @override
  void initState() {
    super.initState();
    futureUsers = Userservice().getUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina Personas'), backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: FutureBuilder<List<User>>(
          future: futureUsers, 
          builder: ((context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              return ListView.separated(
                itemBuilder: (context, index) {
                  User user = snapshot.data?[index];
                  return ListTile(
                    title: Text(user.email),
                    subtitle: Text(user.name.first),
                    trailing: const Icon(Icons.chevron_right_outlined),
                    onTap: (() => {openPage(context, user)}),
                  );
                }, 
                separatorBuilder: (context, index) {
                  return const Divider(color: Colors.red);
                },
                itemCount: snapshot.data!.length
                );
            } else if (snapshot.hasError){
              return Text('Error: ${snapshot.error}');
            }

            return const CircularProgressIndicator();

          }),
        ),
    ));
  }

  openPage(context, User){
    Navigator.push(
      context, MaterialPageRoute(builder: (context) => Detailspage())
      );
  }
}
