import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/core.dart';
import '../models/models.dart';
import '../widgets/widgets.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late Timer _timer;
  Duration _remainingTime = const Duration(hours: 1);

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingTime.inSeconds > 0) {
          _remainingTime = _remainingTime - const Duration(seconds: 1);
        } else {
          _timer.cancel();
          // TODO: Handle payment timeout
        }
      });
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final course = ModalRoute.of(context)!.settings.arguments as Course;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: Text(
          'Payment',
          style: GoogleFonts.poppins(
            color: AppColors.textLight,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textLight),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Payment Summary
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Payment Summary',
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                        child: Image.network(
                          course.imageUrl,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 60,
                              height: 60,
                              color: AppColors.primaryLight.withOpacity(0.1),
                              child: const Icon(
                                Icons.image_not_supported,
                                size: 30,
                                color: AppColors.textSecondary,
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(width: AppConstants.paddingMedium),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course.title,
                              style: GoogleFonts.poppins(
                                fontSize: AppConstants.fontSizeMedium,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              course.category,
                              style: GoogleFonts.poppins(
                                fontSize: AppConstants.fontSizeSmall,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Text(
                        '\$${course.price.toStringAsFixed(0)}',
                        style: GoogleFonts.poppins(
                          fontSize: AppConstants.fontSizeLarge,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppConstants.paddingLarge),

                  const Divider(),

                  const SizedBox(height: AppConstants.paddingMedium),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Payment',
                        style: GoogleFonts.poppins(
                          fontSize: AppConstants.fontSizeLarge,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        '\$${course.price.toStringAsFixed(0)}',
                        style: GoogleFonts.poppins(
                          fontSize: AppConstants.fontSizeLarge,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppConstants.paddingExtraLarge),

            // Payment Time Remaining
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              decoration: BoxDecoration(
                color: _remainingTime.inMinutes < 10 ? AppColors.error.withOpacity(0.1) : AppColors.accentGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                border: Border.all(
                  color: _remainingTime.inMinutes < 10 ? AppColors.error : AppColors.accentGreen,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.timer,
                    color: _remainingTime.inMinutes < 10 ? AppColors.error : AppColors.accentGreen,
                    size: 24,
                  ),

                  const SizedBox(width: AppConstants.paddingMedium),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Complete payment within',
                          style: GoogleFonts.poppins(
                            fontSize: AppConstants.fontSizeMedium,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          _formatDuration(_remainingTime),
                          style: GoogleFonts.poppins(
                            fontSize: AppConstants.fontSizeExtraLarge,
                            fontWeight: FontWeight.bold,
                            color: _remainingTime.inMinutes < 10 ? AppColors.error : AppColors.accentGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppConstants.paddingExtraLarge),

            // Bank Account Info
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bank Transfer',
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
                        ),
                        child: const Icon(
                          Icons.account_balance,
                          color: AppColors.primaryDark,
                        ),
                      ),

                      const SizedBox(width: AppConstants.paddingMedium),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bank Central Asia (BCA)',
                              style: GoogleFonts.poppins(
                                fontSize: AppConstants.fontSizeMedium,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              'Account: 1234567890',
                              style: GoogleFonts.poppins(
                                fontSize: AppConstants.fontSizeSmall,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            Text(
                              'Name: SpaceLearn Academy',
                              style: GoogleFonts.poppins(
                                fontSize: AppConstants.fontSizeSmall,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        icon: const Icon(Icons.copy),
                        onPressed: () {
                          // TODO: Implement copy to clipboard
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Account number copied')),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppConstants.paddingExtraLarge),

            // Payment Instructions
            Text(
              'Payment Instructions',
              style: GoogleFonts.poppins(
                fontSize: AppConstants.fontSizeLarge,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            _buildInstructionItem(
              'ATM BCA',
              'Insert card → Enter PIN → Select Transfer → To BCA Account → Enter account number → Enter amount → Confirm',
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            _buildInstructionItem(
              'Mobile Banking BCA',
              'Open BCA Mobile → Login → m-Transfer → BCA Account → Enter account number → Enter amount → Confirm',
            ),

            const SizedBox(height: AppConstants.paddingExtraLarge * 2),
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
                text: 'Change Payment',
                onPressed: () {
                  // TODO: Implement change payment method
                },
                isOutlined: true,
              ),
            ),
            const SizedBox(width: AppConstants.paddingMedium),
            Expanded(
              child: CustomButton(
                text: 'Payment Done',
                onPressed: () {
                  // TODO: Implement payment confirmation
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Payment Confirmation'),
                      content: const Text('Are you sure you have completed the payment?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Payment successful!')),
                            );
                          },
                          child: const Text('Confirm'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionItem(String title, String description) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: AppConstants.fontSizeMedium,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: AppConstants.paddingSmall),

          Text(
            description,
            style: GoogleFonts.poppins(
              fontSize: AppConstants.fontSizeSmall,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}