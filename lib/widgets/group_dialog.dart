import 'package:flutter/material.dart';

class GroupDialog extends StatefulWidget {
  final Function(String) onSave;

  const GroupDialog({super.key, required this.onSave});

  @override
  State<GroupDialog> createState() => _GroupDialogState();
}

class _GroupDialogState extends State<GroupDialog> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create New Group'),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(
          labelText: 'Group Name',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed:
              _controller.text.isEmpty
                  ? null
                  : () {
                    widget.onSave(_controller.text);
                    Navigator.of(context).pop();
                  },
          child: const Text('Create'),
        ),
      ],
    );
  }
}
