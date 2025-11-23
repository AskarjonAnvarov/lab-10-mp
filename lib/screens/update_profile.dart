import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class UpdateProfileScreen extends StatefulWidget {
const UpdateProfileScreen({super.key});


@override
State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}


class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
final nameCtrl = TextEditingController();
final photoCtrl = TextEditingController();


update() async {
try {
await FirebaseAuth.instance.currentUser!.updateDisplayName(nameCtrl.text.trim());
await FirebaseAuth.instance.currentUser!.updatePhotoURL(photoCtrl.text.trim());
ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile Updated!")));
} catch (e) {
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
}
}


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text("Update Profile")),
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
children: [
TextFormField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Display Name")),
const SizedBox(height: 20),
TextFormField(controller: photoCtrl, decoration: const InputDecoration(labelText: "Photo URL")),
const SizedBox(height: 20),
ElevatedButton(onPressed: update, child: const Text("Save")),
],
),
),
);
}
}