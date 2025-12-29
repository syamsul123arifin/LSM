import 'lesson.dart';

class Course {
  final String id;
  final String title;
  final String description;
  final String category;
  final double rating;
  final int totalHours;
  final double price;
  final String imageUrl;
  final List<Lesson> lessons;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.rating,
    required this.totalHours,
    required this.price,
    required this.imageUrl,
    required this.lessons,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      rating: json['rating'].toDouble(),
      totalHours: json['totalHours'],
      price: json['price'].toDouble(),
      imageUrl: json['imageUrl'],
      lessons: (json['lessons'] as List)
          .map((lesson) => Lesson.fromJson(lesson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'rating': rating,
      'totalHours': totalHours,
      'price': price,
      'imageUrl': imageUrl,
      'lessons': lessons.map((lesson) => lesson.toJson()).toList(),
    };
  }
}