import 'package:flutter/material.dart';
import '../models/link_model.dart';

class LinkCard extends StatelessWidget {
  final SavedLink link;
  final VoidCallback onDelete;
  final VoidCallback onLaunch;
  final List<LinkGroup> groups;
  final Function(String?) onGroupChange;

  const LinkCard({
    super.key,
    required this.link,
    required this.onDelete,
    required this.onLaunch,
    required this.groups,
    required this.onGroupChange,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: const Icon(Icons.link),
        title: Text(
          link.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              link.url,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 4),
            _buildGroupSelector(),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.open_in_new, size: 20),
              onPressed: onLaunch,
            ),
            IconButton(
              icon: const Icon(Icons.delete, size: 20),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupSelector() {
    final currentGroup = groups.firstWhere(
      (group) => group.id == link.groupId,
      orElse: () => LinkGroup.create(name: 'No Group'),
    );

    return DropdownButton<String>(
      value: link.groupId,
      isDense: true,
      underline: const SizedBox(),
      items: [
        const DropdownMenuItem(
          value: null,
          child: Text('No Group', style: TextStyle(fontSize: 12)),
        ),
        ...groups.map((group) {
          return DropdownMenuItem(
            value: group.id,
            child: Text(group.name, style: const TextStyle(fontSize: 12)),
          );
        }).toList(),
      ],
      onChanged: onGroupChange,
    );
  }
}
