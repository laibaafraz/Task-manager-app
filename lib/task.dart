class Task {
  String title;
  bool isCompleted;
 
  Task({
    required this.title,
    this.isCompleted = false,
  });
 
  // Convert Task to a string to save in SharedPreferences
  // Format: "title|isCompleted"
  String toJson() {
    return '$title|$isCompleted';
  }
 
  // Convert string back to Task object
  factory Task.fromJson(String data) {
    List<String> parts = data.split('|');
    return Task(
      title: parts[0],
      isCompleted: parts[1] == 'true',
    );
  }
}
 