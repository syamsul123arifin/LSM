import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/models.dart';

class CourseProvider with ChangeNotifier {
  List<Course> _courses = [];
  List<Category> _categories = [];
  bool _isLoading = false;

  List<Course> get courses => _courses;
  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;

  List<Course> get popularCourses => _courses.where((course) => course.rating >= 4.5).toList();

  List<Course> getCoursesByCategory(String category) {
    return _courses.where((course) => course.category == category).toList();
  }

  Future<void> loadCourses() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load courses from JSON
      final String coursesJson = await rootBundle.loadString('assets/data/courses.json');
      final List<dynamic> coursesData = json.decode(coursesJson);
      _courses = coursesData.map((data) => Course.fromJson(data)).toList();

      // Load categories from JSON
      final String categoriesJson = await rootBundle.loadString('assets/data/categories.json');
      final List<dynamic> categoriesData = json.decode(categoriesJson);
      _categories = categoriesData.map((data) => Category.fromJson(data)).toList();
    } catch (e) {
      debugPrint('Error loading data: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Course? getCourseById(String id) {
    return _courses.firstWhere((course) => course.id == id);
  }

  void updateLessonStatus(String courseId, String lessonId, LessonStatus status) {
    final courseIndex = _courses.indexWhere((course) => course.id == courseId);
    if (courseIndex != -1) {
      final lessonIndex = _courses[courseIndex].lessons.indexWhere((lesson) => lesson.id == lessonId);
      if (lessonIndex != -1) {
        _courses[courseIndex].lessons[lessonIndex] = Lesson(
          id: _courses[courseIndex].lessons[lessonIndex].id,
          title: _courses[courseIndex].lessons[lessonIndex].title,
          description: _courses[courseIndex].lessons[lessonIndex].description,
          videoUrl: _courses[courseIndex].lessons[lessonIndex].videoUrl,
          status: status,
          duration: _courses[courseIndex].lessons[lessonIndex].duration,
        );
        notifyListeners();
      }
    }
  }
}