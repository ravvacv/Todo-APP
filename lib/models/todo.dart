class Todo {
  int id;
  String title;
  String? description;
  bool done;

  Todo({
    required this.id,
    required this.title,
    this.description,
    this.done = false,
  });
}
