// lib/models/task_model.dart
import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class TaskModel {
  String? objectId;
  String? title;
  String? description;

  TaskModel({this.objectId, this.title, this.description});

  factory TaskModel.fromParseObject(ParseObject o) {
    return TaskModel(
      objectId: o.objectId,
      title: o.get<String>('title'),
      description: o.get<String>('description'),
    );
  }

  ParseObject toParseObject() {
    final p = ParseObject('Task');
    if (objectId != null) p.objectId = objectId;
    if (title != null) p.set<String>('title', title!);
    if (description != null) p.set<String>('description', description!);
    return p;
  }

  static Future<bool> addTask(String title, String description) async {
    final parseObj = ParseObject('Task')
      ..set<String>('title', title)
      ..set<String>('description', description);

    final response = await parseObj.save();

    //return response.success ?? false;
    if (response.success == true) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> updateTask(
    String objectId,
    String title,
    String description,
  ) async {
    final parseObj = ParseObject('Task')
      ..objectId = objectId
      ..set<String>('title', title)
      ..set<String>('description', description);

    final response = await parseObj.save();

    //return response.success ?? false;
    if (response.success == true) {
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> deleteTask(String objectId) async {
    final parseObj = ParseObject('Task')..objectId = objectId;
    final response = await parseObj.delete();

    //return response.success ?? false;
    if (response.success == true) {
      return true;
    } else {
      return false;
    }
  }

  static Future<List<TaskModel>> getTasks() async {
    final query = QueryBuilder<ParseObject>(ParseObject('Task'))
      ..orderByDescending('createdAt');
    final response = await query.query();
    if (response.success && response.results != null) {
      final results = response.results as List<ParseObject>;
      return results.map((o) => TaskModel.fromParseObject(o)).toList();
    }
    return <TaskModel>[];
  }
}
