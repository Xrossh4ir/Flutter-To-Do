import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

Future<void> saveListCount(int count) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('listCount', count);
}

Future<void> saveTaskList(List<dynamic> taskList) async {
  final prefs = await SharedPreferences.getInstance();
  String encodedData = jsonEncode(taskList);
  await prefs.setString('taskList', encodedData);
}


Future<int> loadListCount() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getInt('listCount') ?? 0;
}

Future<List<dynamic>> loadTaskList() async {
  final prefs = await SharedPreferences.getInstance();
  String? data = prefs.getString('taskList');
  if (data == null) return [];
  List<dynamic> decodedData = jsonDecode(data);
  return decodedData;
}

Future<void> toggleTask(int index) async {
  final prefs = await SharedPreferences.getInstance();
  String? data = prefs.getString('taskList');
  if (data == null) return;
  List<dynamic> taskList = jsonDecode(data);
  taskList[index][1] = !taskList[index][1];
  String encoded = jsonEncode(taskList);
  await prefs.setString('taskList', encoded);
}


Future<void> addTask(String title) async {
  final prefs = await SharedPreferences.getInstance();
  String? data = prefs.getString('taskList');
  List<dynamic> taskList =
      data != null ? jsonDecode(data) : [];
  taskList.add([title, false]);
  await prefs.setString('taskList', jsonEncode(taskList));
  await prefs.setInt('listCount', taskList.length);
}

Future<void> deleteTask(int index) async {
  final prefs = await SharedPreferences.getInstance();
  String? data = prefs.getString('taskList');
  if (data == null) return;
  List<dynamic> taskList = jsonDecode(data);
  taskList.removeAt(index);
  await prefs.setString(
      'taskList', jsonEncode(taskList));
  await prefs.setInt('listCount', taskList.length);
}

Future<void> editTask(int index, String newTitle) async {
  final prefs = await SharedPreferences.getInstance();
  String? data = prefs.getString('taskList');
  if (data == null) return;
  List<dynamic> taskList = jsonDecode(data);
  taskList[index][0] = newTitle;
  await prefs.setString(
      'taskList', jsonEncode(taskList));
}
