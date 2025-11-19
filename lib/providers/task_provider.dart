import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_app/models/task.dart';

class TaskProvider with ChangeNotifier {
  final Box<Task> _taskBox = Hive.box<Task>('tasks');
  
  List<Task> get allTasks => _taskBox.values.toList();
  
  List<Task> get activeTasks => 
      _taskBox.values.where((task) => !task.isCompleted).toList();
  
  List<Task> get completedTasks => 
      _taskBox.values.where((task) => task.isCompleted).toList();
  
  int get totalTasks => _taskBox.length;
  
  int get completedTasksCount => completedTasks.length;
  
  int get activeTasksCount => activeTasks.length;
  
  // Filter options
  String _filterCategory = 'All';
  String _sortBy = 'date'; // 'date', 'priority', 'title'
  bool _showCompleted = true;
  
  String get filterCategory => _filterCategory;
  String get sortBy => _sortBy;
  bool get showCompleted => _showCompleted;
  
  List<Task> get filteredTasks {
    List<Task> tasks = _showCompleted ? allTasks : activeTasks;
    
    // Filter by category
    if (_filterCategory != 'All') {
      tasks = tasks.where((task) => task.category == _filterCategory).toList();
    }
    
    // Sort
    switch (_sortBy) {
      case 'priority':
        tasks.sort((a, b) => b.priority.compareTo(a.priority));
        break;
      case 'title':
        tasks.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'date':
      default:
        tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }
    
    return tasks;
  }
  
  List<String> get categories {
    final cats = allTasks.map((task) => task.category).toSet().toList();
    cats.sort();
    return ['All', ...cats];
  }
  
  void addTask(Task task) {
    _taskBox.put(task.id, task);
    notifyListeners();
  }
  
  void updateTask(Task task) {
    _taskBox.put(task.id, task);
    notifyListeners();
  }
  
  void deleteTask(String taskId) {
    _taskBox.delete(taskId);
    notifyListeners();
  }
  
  void toggleTaskCompletion(String taskId) {
    final task = _taskBox.get(taskId);
    if (task != null) {
      task.isCompleted = !task.isCompleted;
      _taskBox.put(taskId, task);
      notifyListeners();
    }
  }
  
  void setFilterCategory(String category) {
    _filterCategory = category;
    notifyListeners();
  }
  
  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    notifyListeners();
  }
  
  void setShowCompleted(bool show) {
    _showCompleted = show;
    notifyListeners();
  }
}

