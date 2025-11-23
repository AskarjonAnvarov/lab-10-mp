import 'package:flutter/material.dart';


class CustomButton extends StatefulWidget {
final String text;
final VoidCallback onPressed;
final bool loading;


const CustomButton({
super.key,
required this.text,
required this.onPressed,
this.loading = false,
});


@override
State<CustomButton> createState() => _CustomButtonState();
}


class _CustomButtonState extends State<CustomButton> {
double scale = 1.0;


@override
Widget build(BuildContext context) {
return GestureDetector(
onTapDown: (_) => setState(() => scale = 0.95),
onTapUp: (_) => setState(() => scale = 1.0),
onTap: widget.loading ? null : widget.onPressed,
child: AnimatedScale(
scale: scale,
duration: const Duration(milliseconds: 120),
child: Container(
padding: const EdgeInsets.symmetric(vertical: 14),
decoration: BoxDecoration(
color: Colors.blue,
borderRadius: BorderRadius.circular(14),
),
child: Center(
child: widget.loading
? const CircularProgressIndicator(color: Colors.white)
: Text(
widget.text,
style: const TextStyle(color: Colors.white, fontSize: 18),
),
),
),
),
);
}