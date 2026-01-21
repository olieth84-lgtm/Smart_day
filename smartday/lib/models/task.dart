class Task {
  String name;
  String time;
  bool isDone;
  bool isPriority;

  Task({
    required this.name, 
    required this.time, 
    this.isDone = false, 
    this.isPriority = false
  });
}