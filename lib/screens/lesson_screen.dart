import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/core.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    final courseId = args['courseId']!;
    final lessonId = args['lessonId']!;

    final courseProvider = Provider.of<CourseProvider>(context);
    final course = courseProvider.getCourseById(courseId);
    final lesson = course?.lessons.firstWhere((l) => l.id == lessonId);

    if (course == null || lesson == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Lesson Not Found')),
        body: const Center(child: Text('Lesson not found')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: Text(
          course.title,
          style: GoogleFonts.poppins(
            color: AppColors.textLight,
            fontWeight: FontWeight.w600,
            fontSize: AppConstants.fontSizeMedium,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textLight),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border, color: AppColors.textLight),
            onPressed: () {
              // TODO: Implement bookmark
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Video Player Section
          Container(
            height: 250,
            width: double.infinity,
            color: Colors.black,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Placeholder for video
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(course.imageUrl),
                      fit: BoxFit.cover,
                      opacity: 0.3,
                    ),
                  ),
                ),

                // Play/Pause Button
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isPlaying = !_isPlaying;
                    });
                  },
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.textLight.withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 40,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),

                // Video Controls Overlay
                if (_isPlaying) ...[
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Column(
                      children: [
                        // Progress Bar
                        LinearProgressIndicator(
                          value: 0.3, // Dummy progress
                          backgroundColor: AppColors.textLight.withOpacity(0.3),
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accentGreen),
                        ),

                        const SizedBox(height: 10),

                        // Time
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '05:23',
                              style: GoogleFonts.poppins(
                                color: AppColors.textLight,
                                fontSize: AppConstants.fontSizeSmall,
                              ),
                            ),
                            Text(
                              '18:45',
                              style: GoogleFonts.poppins(
                                color: AppColors.textLight,
                                fontSize: AppConstants.fontSizeSmall,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Lesson Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Lesson Title
                  Text(
                    lesson.title,
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeTitle,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  // Lesson Description
                  Text(
                    lesson.description,
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeMedium,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingExtraLarge),

                  // Course Progress
                  Text(
                    'Course Progress',
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  // Progress Indicator
                  Container(
                    padding: const EdgeInsets.all(AppConstants.paddingMedium),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.cardShadow,
                          blurRadius: AppConstants.shadowBlurRadius,
                          spreadRadius: AppConstants.shadowSpreadRadius,
                          offset: Offset(0, AppConstants.shadowOffset),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Overall Progress',
                              style: GoogleFonts.poppins(
                                fontSize: AppConstants.fontSizeMedium,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              '30%',
                              style: GoogleFonts.poppins(
                                fontSize: AppConstants.fontSizeMedium,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: AppConstants.paddingMedium),

                        LinearProgressIndicator(
                          value: 0.3,
                          backgroundColor: AppColors.textSecondary.withOpacity(0.2),
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryDark),
                        ),

                        const SizedBox(height: AppConstants.paddingSmall),

                        Text(
                          '3 of 10 lessons completed',
                          style: GoogleFonts.poppins(
                            fontSize: AppConstants.fontSizeSmall,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingExtraLarge),

                  // Lesson List
                  Text(
                    'Lessons',
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: course.lessons.length,
                    itemBuilder: (context, index) {
                      final lessonItem = course.lessons[index];
                      final isCurrentLesson = lessonItem.id == lesson.id;

                      return Container(
                        margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
                        child: LessonTile(
                          lesson: lessonItem,
                          onTap: () {
                            if (lessonItem.id != lesson.id) {
                              Navigator.of(context).pushReplacementNamed(
                                '/lesson',
                                arguments: {
                                  'courseId': course.id,
                                  'lessonId': lessonItem.id,
                                },
                              );
                            }
                          },
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: AppConstants.paddingExtraLarge),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Action Button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          boxShadow: [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: AppConstants.shadowBlurRadius,
              offset: Offset(0, -AppConstants.shadowOffset),
            ),
          ],
        ),
        child: CustomButton(
          text: lesson.status == LessonStatus.completed ? 'Completed' : 'Mark as Complete',
          onPressed: lesson.status == LessonStatus.completed
              ? null
              : () {
                  courseProvider.updateLessonStatus(
                    courseId,
                    lessonId,
                    LessonStatus.completed,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Lesson marked as completed!')),
                  );

                  setState(() {});
                },
        ),
      ),
    );
  }
}