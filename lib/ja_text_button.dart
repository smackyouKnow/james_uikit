import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class JATextButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final String text;
  const JATextButton({super.key, required this.onPressed, required this.text});

  @override
  State<StatefulWidget> createState() {
    return _JATextButtonState();
  }
}

class _JATextButtonState extends State<JATextButton> {
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
        onPressed: widget.onPressed,
        child: Text(
          widget.text,
        ));
  }
}
