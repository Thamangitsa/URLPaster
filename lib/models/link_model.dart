class LinkGroup {
  final String id;
  String name;
  final List<SavedLink> links;
  DateTime createdAt;

  LinkGroup({
    required this.id,
    required this.name,
    required this.links,
    required this.createdAt,
  });

  LinkGroup.create({required this.name})
    : id = DateTime.now().millisecondsSinceEpoch.toString(),
      links = [],
      createdAt = DateTime.now();
}

class SavedLink {
  final String id;
  String url;
  String title;
  String? description;
  DateTime savedAt;
  String? groupId;

  SavedLink({
    required this.id,
    required this.url,
    required this.title,
    this.description,
    required this.savedAt,
    this.groupId,
  });

  SavedLink.create({
    required this.url,
    required this.title,
    this.description,
    this.groupId,
  }) : id = DateTime.now().millisecondsSinceEpoch.toString(),
       savedAt = DateTime.now();
}
