class Source {
  final String? id;
  final String name;

  Source({this.id, required this.name});
  factory Source.fromMap(Map<String, dynamic> data) {
    return Source(id: data["id"], name: data["name"]);
  }

  Map<String, dynamic> toMap() {
    return {"id": id, "name": name};
  }
}
