import 'package:flutter/cupertino.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final double fontSize;
  const TextWidget({required this.text, required this.fontSize, super.key});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: TextStyle(fontSize: fontSize),);
  }
}