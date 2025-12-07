import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/tool.dart';
import '../models/use_case.dart';
import '../models/category.dart';

class DataRepository {
  Future<List<Tool>> getTools() async {
    final String response = await rootBundle.loadString(
      'assets/data/tools.json',
    );
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Tool.fromJson(json)).toList();
  }

  Future<List<UseCase>> getUseCases() async {
    final String response = await rootBundle.loadString(
      'assets/data/use_cases.json',
    );
    final List<dynamic> data = json.decode(response);
    return data.map((json) => UseCase.fromJson(json)).toList();
  }

  Future<List<Category>> getCategories() async {
    final String response = await rootBundle.loadString(
      'assets/data/categories.json',
    );
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Category.fromJson(json)).toList();
  }
}
