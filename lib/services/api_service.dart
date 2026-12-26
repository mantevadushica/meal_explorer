import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class ApiService {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  // Get all categories
  Future<List<Category>> getCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['categories'] as List)
          .map((json) => Category.fromJson(json))
          .toList();
    }

    throw Exception('Failed to load categories');
  }

  // Get meals by category
  Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/filter.php').replace(
        queryParameters: {'c': category},
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['meals'] as List? ?? [])
          .map((json) => Meal.fromJson(json))
          .toList();
    }

    throw Exception('Failed to load meals');
  }

  // Search meals within selected category
  Future<List<Meal>> searchMeals(
      String query, String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/search.php').replace(
        queryParameters: {'s': query},
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['meals'] as List? ?? [])
          .map((json) => Meal.fromJson(json))
          .where((meal) => meal.category == category)
          .toList();
    }

    throw Exception('Failed to search meals');
  }

  // Get meal details
  Future<Meal> getMealDetails(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/lookup.php').replace(
        queryParameters: {'i': id},
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meals = data['meals'] as List?;

      if (meals != null && meals.isNotEmpty) {
        return Meal.fromJson(meals.first);
      }
    }

    throw Exception('Failed to load meal details');
  }

  // Get random meal
  Future<Meal> getRandomMeal() async {
    final response = await http.get(
      Uri.parse('$baseUrl/random.php'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meals = data['meals'] as List?;

      if (meals != null && meals.isNotEmpty) {
        return Meal.fromJson(meals.first);
      }
    }

    throw Exception('Failed to load random meal');
  }
}