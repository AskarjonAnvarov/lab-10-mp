import 'package:flutter/material.dart';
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
const SizedBox(height: 20),
CustomButton(text: "Login", onPressed: login, loading: loading),
TextButton(
onPressed: () => Navigator.push(
context,
MaterialPageRoute(builder: (_) => const ResetPasswordScreen()),
),
child: const Text("Forgot Password?"),
),
TextButton(
onPressed: () => Navigator.push(
context,
MaterialPageRoute(builder: (_) => const SignUpScreen()),
),
child: const Text("Create Account"),
)
],
),
),
);
}
}