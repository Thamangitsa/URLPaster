import 'package:flutter/material.dart';
import '../models/link_model.dart';
import '../services/link_service.dart';

class AddLinkDialog extends StatefulWidget {
  final Function(SavedLink) onSave;
  final List<LinkGroup> groups;

  const AddLinkDialog({super.key, required this.onSave, required this.groups});

  @override
  State<AddLinkDialog> createState() => _AddLinkDialogState();
}

class _AddLinkDialogState extends State<AddLinkDialog> {
  final _urlController = TextEditingController();
  final _titleController = TextEditingController();
  String? _selectedGroupId;
  bool _isLoading = false;

  Future<void> _fetchTitle() async {
    if (_urlController.text.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      final title = await LinkService.fetchTitleFromUrl(_urlController.text);
      _titleController.text = title;
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _saveLink() {
    if (_urlController.text.isEmpty || _titleController.text.isEmpty) return;

    final link = SavedLink.create(
      url: _urlController.text,
      title: _titleController.text,
      groupId: _selectedGroupId,
    );

    widget.onSave(link);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Link'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _urlController,
              decoration: const InputDecoration(
                labelText: 'URL',
                hintText: 'https://example.com',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed:
                      _urlController.text.isNotEmpty ? _fetchTitle : null,
                ),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedGroupId,
              decoration: const InputDecoration(
                labelText: 'Group',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('No Group')),
                ...widget.groups.map((group) {
                  return DropdownMenuItem(
                    value: group.id,
                    child: Text(group.name),
                  );
                }).toList(),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedGroupId = value;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed:
              _urlController.text.isNotEmpty && _titleController.text.isNotEmpty
                  ? _saveLink
                  : null,
          child:
              _isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Save'),
        ),
      ],
    );
  }
}
