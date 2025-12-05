import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class JATextButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final String text;
  final Color? backColor;
  const JATextButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backColor,
  });

  @override
  State<StatefulWidget> createState() {
    return _JATextButtonState();
  }
}

class _JATextButtonState extends State<JATextButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.backColor,
      child: OutlinedButton(
        onPressed: widget.onPressed,

        child: Text(
          widget.text,
        )),
    );
  }
}
