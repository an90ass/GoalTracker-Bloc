import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required TextEditingController goalController,
    required this.title,
    required this.prefixIcon
  }) : _goalController = goalController;

  final TextEditingController _goalController;
  final String title;
  final IconData prefixIcon;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _goalController,
      decoration: InputDecoration(
        labelText: title,
        prefixIcon: Icon(prefixIcon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      style: const TextStyle(fontSize: 16),
      textCapitalization: TextCapitalization.sentences,
    );
  }
}