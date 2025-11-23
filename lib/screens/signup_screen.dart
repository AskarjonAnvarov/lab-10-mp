import 'package:flutter/material.dart';
return;
}


if (passCtrl.text != confirmCtrl.text) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text("Passwords do not match")),
);
return;
}


if (passCtrl.text.length < 6) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text("Password must be at least 6 characters")),
);
return;
}


setState(() => loading = true);


try {
await FirebaseAuth.instance.createUserWithEmailAndPassword(
email: emailCtrl.text.trim(),
password: passCtrl.text.trim(),
);


ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text("Registration successful!")),
);
} catch (e) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text(e.toString())),
);
} finally {
setState(() => loading = false);
}
}


@override
Widget build(BuildContext context) {
return Scaffold(
body: Padding(
padding: const EdgeInsets.all(20),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
TextFormField(
controller: emailCtrl,
decoration: const InputDecoration(labelText: "Email"),
),
const SizedBox(height: 15),
TextFormField(
controller: passCtrl,
decoration: const InputDecoration(labelText: "Password"),
obscureText: true,
),
const SizedBox(height: 15),
TextFormField(
controller: confirmCtrl,
decoration: const InputDecoration(labelText: "Confirm Password"),
obscureText: true,
),
const SizedBox(height: 20),
CustomButton(text: "Register", onPressed: register, loading: loading),
],
),
),
);
}
}