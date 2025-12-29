import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/core.dart';
import '../models/models.dart';

class LessonTile extends StatelessWidget {
  final Lesson lesson;
  final VoidCallback? onTap;
  final bool showProgress;

  const LessonTile({
    super.key,
    required this.lesson,
    this.onTap,
    this.showProgress = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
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
        child: Row(
          children: [
            // Status Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _getStatusColor().withOpacity(0.1),
              ),
              child: Icon(
                _getStatusIcon(),
                color: _getStatusColor(),
                size: 20,
              ),
            ),

            const SizedBox(width: AppConstants.paddingMedium),

            // Lesson Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeMedium,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${lesson.duration} min',
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeSmall,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Status Text and Progress
            if (showProgress) ...[
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _getStatusText(),
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeSmall,
                      fontWeight: FontWeight.w500,
                      color: _getStatusColor(),
                    ),
                  ),
                  if (lesson.status == LessonStatus.inProgress) ...[
                    const SizedBox(height: 4),
                    SizedBox(
                      width: 60,
                      child: LinearProgressIndicator(
                        value: 0.6, // Dummy progress
                        backgroundColor: AppColors.textSecondary.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(_getStatusColor()),
                      ),
                    ),
                  ],
                ],
              ),
            ] else ...[
              const Icon(
                Icons.play_arrow,
                color: AppColors.primaryDark,
                size: 24,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (lesson.status) {
      case LessonStatus.completed:
        return AppColors.success;
      case LessonStatus.inProgress:
        return AppColors.primaryDark;
      case LessonStatus.notStarted:
        return AppColors.textSecondary;
    }
  }

  IconData _getStatusIcon() {
    switch (lesson.status) {
      case LessonStatus.completed:
        return Icons.check_circle;
      case LessonStatus.inProgress:
        return Icons.play_circle_fill;
      case LessonStatus.notStarted:
        return Icons.radio_button_unchecked;
    }
  }

  String _getStatusText() {
    switch (lesson.status) {
      case LessonStatus.completed:
        return 'Completed';
      case LessonStatus.inProgress:
        return 'In Progress';
      case LessonStatus.notStarted:
        return 'Not Started';
    }
  }
}