import 'package:flutter/material.dart';


Widget headingText(String text) {
  return Text(
    text,
    style: const TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
  );
}


Widget customTextField({
  required String label,
  required IconData icon,
  bool obscure = false,
  required Function(String) onChanged,
  Widget? suffix,
}) {
  return TextField(
    obscureText: obscure,
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
    ),
    onChanged: onChanged,
  );
}


Widget primaryButton(String title, VoidCallback onTap) {
  return SizedBox(
    width: 200,
    height: 45,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
        ),
      ),
    ),
  );
}
