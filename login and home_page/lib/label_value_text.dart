import 'package:flutter/material.dart';

class LabelValueText extends StatelessWidget {
  final String label;
  final String value;
  final String? extra;
  final String fontFamily;

  const LabelValueText({
    super.key,
    required this.label,
    required this.value,
    this.extra,
    this.fontFamily = "JetBrainsMono",
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: 20,
          fontFamily: fontFamily,
          color: Colors.black,
        ),
        children: [
          TextSpan(
            text: "$label : ",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: value),
          if (extra != null) TextSpan(text: "  $extra"),
        ],
      ),
    );
  }
}

