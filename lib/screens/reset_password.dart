import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class ResetPasswordScreen extends StatefulWidget {
const ResetPasswordScreen({super.key});


@override
State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}


class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
final emailCtrl = TextEditingController();


reset() async {
try {
await FirebaseAuth.instance.sendPasswordResetEmail(email: emailCtrl.text.trim());
ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Reset link sent!")));
} catch (e) {
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
}
}


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text("Reset Password")),
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
children: [
TextFormField(controller: emailCtrl, decoration: const InputDecoration(labelText: "Enter your email")),
const SizedBox(height: 20),
ElevatedButton(onPressed: reset, child: const Text("Send Reset Email")),
],
),
),
);
}
}