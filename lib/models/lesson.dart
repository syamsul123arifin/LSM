enum LessonStatus {
  notStarted,
  inProgress,
  completed,
}

class Lesson {
  final String id;
  final String title;
  final String description;
  final String videoUrl;
  final LessonStatus status;
  final int duration; // in minutes

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.status,
    required this.duration,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      videoUrl: json['videoUrl'],
      status: LessonStatus.values[json['status']],
      duration: json['duration'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'videoUrl': videoUrl,
      'status': status.index,
      'duration': duration,
    };
  }
}