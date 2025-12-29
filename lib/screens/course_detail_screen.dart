import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/core.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courseId = ModalRoute.of(context)!.settings.arguments as String;
    final courseProvider = Provider.of<CourseProvider>(context);
    final course = courseProvider.getCourseById(courseId);

    if (course == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Course Not Found')),
        body: const Center(child: Text('Course not found')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course Header Image
            Stack(
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(course.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.primaryDark.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ),

                // Back Button
                Positioned(
                  top: 40,
                  left: AppConstants.paddingLarge,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground.withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),

                // Favorite Button
                Positioned(
                  top: 40,
                  right: AppConstants.paddingLarge,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground.withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.favorite_border, color: AppColors.textPrimary),
                      onPressed: () {
                        // TODO: Implement favorite functionality
                      },
                    ),
                  ),
                ),
              ],
            ),

            // Course Info
            Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paddingMedium,
                      vertical: AppConstants.paddingSmall,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                    ),
                    child: Text(
                      course.category,
                      style: GoogleFonts.poppins(
                        fontSize: AppConstants.fontSizeSmall,
                        fontWeight: FontWeight.w500,
                        color: AppColors.accentGreen,
                      ),
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  // Title
                  Text(
                    course.title,
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeTitle,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  // Rating and Duration
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 20,
                        color: AppColors.accentYellow,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        course.rating.toStringAsFixed(1),
                        style: GoogleFonts.poppins(
                          fontSize: AppConstants.fontSizeMedium,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: AppConstants.paddingLarge),
                      const Icon(
                        Icons.access_time,
                        size: 20,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${course.totalHours}h total',
                        style: GoogleFonts.poppins(
                          fontSize: AppConstants.fontSizeMedium,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppConstants.paddingLarge),

                  // Price
                  Text(
                    '\$${course.price.toStringAsFixed(0)}',
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeExtraLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDark,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingLarge),

                  // Description
                  Text(
                    'About this course',
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  Text(
                    course.description,
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeMedium,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingExtraLarge),

                  // Lessons
                  Text(
                    'Course Content',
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
                      final lesson = course.lessons[index];
                      return LessonTile(
                        lesson: lesson,
                        showProgress: false,
                        onTap: () {
                          Navigator.of(context).pushNamed(
                            '/lesson',
                            arguments: {
                              'courseId': course.id,
                              'lessonId': lesson.id,
                            },
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: AppConstants.paddingExtraLarge * 2),
                ],
              ),
            ),
          ],
        ),
      ),

      // Bottom Action Buttons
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
        child: Row(
          children: [
            Expanded(
              child: CustomButton(
                text: 'Add to Cart',
                onPressed: () {
                  // TODO: Implement add to cart
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to cart')),
                  );
                },
                isOutlined: true,
              ),
            ),
            const SizedBox(width: AppConstants.paddingMedium),
            Expanded(
              child: CustomButton(
                text: 'Buy Now',
                onPressed: () {
                  Navigator.of(context).pushNamed('/payment', arguments: course);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}