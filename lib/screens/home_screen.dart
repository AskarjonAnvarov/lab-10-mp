import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'update_profile.dart';


class HomeScreen extends StatelessWidget {
const HomeScreen({super.key});


@override
Widget build(BuildContext context) {
final user = FirebaseAuth.instance.currentUser;


return Scaffold(
appBar: AppBar(
title: const Text("Home"),
actions: [
IconButton(
icon: const Icon(Icons.logout),
onPressed: () async {
await FirebaseAuth.instance.signOut();
Navigator.pop(context);
},
)
],
),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text("Hello, ${user?.email}!", style: const TextStyle(fontSize: 20)),
const SizedBox(height: 20),
ElevatedButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UpdateProfileScreen())),
child: const Text("Update Profile"),
)
],
),
),
);
}
}