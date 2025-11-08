class Notes{
  final String id;
  String title;
  String description;
  String dateUpdated;
  final String dateCreated;

  Notes(
      this.id,
      this.title,
      this.description,
      this.dateUpdated,
      this.dateCreated,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dateUpdated': dateUpdated,
      'dateCreated': title,
    };
  }

  factory Notes.fromJson(Map<String, dynamic> j) {
    return Notes(
      j['id'] ?? '',
      j['title'] ?? '',
      j['description'] ?? '',
      j['dateUpdated'] ?? '',
      j['dateCreated'] ?? '',
    );
  }
}
