import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const InputField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Escribe una palabra o frase',
        hintText: 'Anita lava la tina',
        // Show a clear button only if the text field is not empty
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  // First, notify the cubit to clear its state
                  onClear();
                  // Then, clear the controller
                  controller.clear();
                },
              )
            : null,
      ),
      style: Theme.of(context).textTheme.bodyLarge,
      autofocus: true,
    );
  }
}
