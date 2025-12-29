import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/core.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    if (user == null) {
      return Scaffold(
        body: const Center(child: Text('User not found')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: Text(
          'Profile',
          style: GoogleFonts.poppins(
            color: AppColors.textLight,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: AppColors.textLight),
            onPressed: () {
              // TODO: Implement settings
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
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
                  // Profile Picture
                  Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: user.avatarUrl != null
                              ? DecorationImage(
                                  image: NetworkImage(user.avatarUrl!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                          color: user.avatarUrl == null ? AppColors.primaryLight.withOpacity(0.1) : null,
                        ),
                        child: user.avatarUrl == null
                            ? const Icon(
                                Icons.person,
                                size: 50,
                                color: AppColors.primaryDark,
                              )
                            : null,
                      ),

                      // Edit Button
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primaryDark,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit,
                            size: 16,
                            color: AppColors.textLight,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppConstants.paddingLarge),

                  // User Info
                  Text(
                    user.name,
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeTitle,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingSmall),

                  Text(
                    user.email,
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.fontSizeMedium,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: AppConstants.paddingMedium),

                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatItem('5', 'Courses'),
                      _buildStatItem('12', 'Completed'),
                      _buildStatItem('4.8', 'Rating'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppConstants.paddingExtraLarge),

            // Menu Items
            _buildMenuItem(
              icon: Icons.person_outline,
              title: 'Edit Profile',
              onTap: () {
                // TODO: Implement edit profile
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Edit profile coming soon!')),
                );
              },
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            _buildMenuItem(
              icon: Icons.book_outlined,
              title: 'My Courses',
              onTap: () {
                // TODO: Navigate to my courses
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('My courses coming soon!')),
                );
              },
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            _buildMenuItem(
              icon: Icons.bookmark_outline,
              title: 'Bookmarks',
              onTap: () {
                // TODO: Implement bookmarks
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Bookmarks coming soon!')),
                );
              },
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            _buildMenuItem(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              onTap: () {
                // TODO: Implement notifications
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Notifications coming soon!')),
                );
              },
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            _buildMenuItem(
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () {
                // TODO: Implement help & support
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Help & support coming soon!')),
                );
              },
            ),

            const SizedBox(height: AppConstants.paddingMedium),

            _buildMenuItem(
              icon: Icons.info_outline,
              title: 'About',
              onTap: () {
                // TODO: Implement about
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('About coming soon!')),
                );
              },
            ),

            const SizedBox(height: AppConstants.paddingExtraLarge),

            // Logout Button
            CustomButton(
              text: 'Logout',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          authProvider.logout();
                          Navigator.of(context).pushNamedAndRemoveUntil('/auth', (route) => false);
                        },
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
                );
              },
              backgroundColor: AppColors.error,
            ),

            const SizedBox(height: AppConstants.paddingExtraLarge),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: AppConstants.fontSizeExtraLarge,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: AppConstants.fontSizeSmall,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
              ),
              child: Icon(
                icon,
                color: AppColors.primaryDark,
                size: 20,
              ),
            ),

            const SizedBox(width: AppConstants.paddingMedium),

            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: AppConstants.fontSizeMedium,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}