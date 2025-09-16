import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_paster/models/link_model.dart';
import 'package:url_paster/widgets/add_link_dilog.dart';
import 'package:url_paster/widgets/group_dialog.dart';
import 'package:url_paster/widgets/link_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<LinkGroup> _groups = [];
  final List<SavedLink> _allLinks = [];
  String _selectedGroupId = 'all';

  @override
  void initState() {
    super.initState();
    _loadDummyData();
  }

  void _loadDummyData() {
    _groups.addAll([
      LinkGroup.create(name: 'Work'),
      LinkGroup.create(name: 'Personal'),
      LinkGroup.create(name: 'Research'),
    ]);
  }

  List<SavedLink> get _filteredLinks {
    if (_selectedGroupId == 'all') return _allLinks;
    return _allLinks.where((link) => link.groupId == _selectedGroupId).toList();
  }

  void _addLink(SavedLink link) {
    setState(() {
      _allLinks.add(link);
    });
  }

  void _addGroup(String name) {
    setState(() {
      _groups.add(LinkGroup.create(name: name));
    });
  }

  void _deleteLink(String id) {
    setState(() {
      _allLinks.removeWhere((link) => link.id == id);
    });
  }

  void _launchUrl(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Link Manager'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddLinkDialog(),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildGroupSelector(),
          Expanded(
            child:
                _filteredLinks.isEmpty
                    ? const Center(
                      child: Text(
                        'No links saved yet!\nTap + to add a link',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    )
                    : ListView.builder(
                      itemCount: _filteredLinks.length,
                      itemBuilder: (context, index) {
                        final link = _filteredLinks[index];
                        return LinkCard(
                          link: link,
                          onDelete: () => _deleteLink(link.id),
                          onLaunch: () => _launchUrl(link.url),
                          groups: _groups,
                          onGroupChange: (groupId) {
                            setState(() {
                              link.groupId = groupId;
                            });
                          },
                        );
                      },
                    ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddLinkDialog(),
        child: const Icon(Icons.add_link),
      ),
    );
  }

  Widget _buildGroupSelector() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          const Text('Group: ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: DropdownButton<String>(
              value: _selectedGroupId,
              isExpanded: true,
              items: [
                const DropdownMenuItem(value: 'all', child: Text('All Links')),
                ..._groups.map((group) {
                  return DropdownMenuItem(
                    value: group.id,
                    child: Text(group.name),
                  );
                }).toList(),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedGroupId = value!;
                });
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.create_new_folder),
            onPressed: () => _showAddGroupDialog(),
          ),
        ],
      ),
    );
  }

  void _showAddLinkDialog() {
    showDialog(
      context: context,
      builder: (context) => AddLinkDialog(onSave: _addLink, groups: _groups),
    );
  }

  void _showAddGroupDialog() {
    showDialog(
      context: context,
      builder: (context) => GroupDialog(onSave: _addGroup),
    );
  }
}
