import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/camera_controller.dart';
import '../theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cameraController = Get.find<AppCameraController>();

    return Scaffold(
      backgroundColor: AppTheme.primaryDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Text(
                'Profil Saya',
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 30),

              Obx(
                () => GestureDetector(
                  onTap: () =>
                      _showImageSourceBottomSheet(context, cameraController),
                  child: Stack(
                    children: [
                      Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppTheme.primaryGradient,
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.accentCyan.withValues(alpha: 0.3),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(3),
                          child: CircleAvatar(
                            radius: 62,
                            backgroundColor: AppTheme.secondaryDark,
                            backgroundImage:
                                cameraController
                                    .profileImagePath
                                    .value
                                    .isNotEmpty
                                ? FileImage(
                                    File(
                                      cameraController.profileImagePath.value,
                                    ),
                                  )
                                : null,
                            child:
                                cameraController.profileImagePath.value.isEmpty
                                ? const Icon(
                                    Icons.person_rounded,
                                    size: 56,
                                    color: AppTheme.textMuted,
                                  )
                                : null,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        right: 4,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppTheme.accentCyan,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppTheme.primaryDark,
                              width: 3,
                            ),
                          ),
                          child: const Icon(
                            Icons.camera_alt_rounded,
                            color: AppTheme.primaryDark,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Tap foto untuk mengubah',
                style: GoogleFonts.poppins(
                  color: AppTheme.textMuted,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: AppTheme.glassCard,
                child: Column(
                  children: [
                    _buildInfoRow(
                      icon: Icons.person_outline,
                      label: 'Nama',
                      value: 'Norma Sidiq Adiluhur',
                    ),
                    _buildDivider(),
                    _buildInfoRow(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: 'norma@gmail.com',
                    ),
                    _buildDivider(),
                    _buildInfoRow(
                      icon: Icons.phone_outlined,
                      label: 'Telepon',
                      value: '+62 812-3456-7890',
                    ),
                    _buildDivider(),
                    _buildInfoRow(
                      icon: Icons.location_on_outlined,
                      label: 'Alamat',
                      value: 'Kota Bekasi, Jawa Barat, Indonesia',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                decoration: AppTheme.glassCard,
                child: Column(
                  children: [
                    _buildMenuItem(
                      icon: Icons.shopping_bag_outlined,
                      label: 'Riwayat Pesanan',
                      color: AppTheme.accentCyan,
                      onTap: () {
                        Get.snackbar(
                          'Info',
                          'Fitur riwayat pesanan coming soon!',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.favorite_outline,
                      label: 'Wishlist',
                      color: AppTheme.accentRed,
                      onTap: () {
                        Get.toNamed('/wishlist');
                      },
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.settings_outlined,
                      label: 'Pengaturan',
                      color: AppTheme.accentPurple,
                      onTap: () {
                        Get.snackbar(
                          'Info',
                          'Fitur pengaturan coming soon!',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.help_outline,
                      label: 'Bantuan',
                      color: AppTheme.accentOrange,
                      onTap: () {
                        Get.snackbar(
                          'Info',
                          'Fitur bantuan coming soon!',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.logout_rounded,
                      label: 'Logout',
                      color: AppTheme.accentRed,
                      onTap: () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.remove('isLoggedIn');
                        Get.offAllNamed('/login');
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'GadgetZone v1.0.0',
                style: GoogleFonts.poppins(
                  color: AppTheme.textMuted,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Made with ❤️ using Flutter',
                style: GoogleFonts.poppins(
                  color: AppTheme.textMuted,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showImageSourceBottomSheet(
    BuildContext context,
    AppCameraController controller,
  ) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: AppTheme.secondaryDark,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.textMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Pilih Sumber Foto',
              style: GoogleFonts.poppins(
                color: AppTheme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSourceOption(
                  icon: Icons.camera_alt_rounded,
                  label: 'Kamera',
                  color: AppTheme.accentCyan,
                  onTap: () {
                    Get.back();
                    controller.setProfileFromCamera();
                  },
                ),
                _buildSourceOption(
                  icon: Icons.photo_library_rounded,
                  label: 'Galeri',
                  color: AppTheme.accentPurple,
                  onTap: () {
                    Get.back();
                    controller.setProfileFromGallery();
                  },
                ),
                if (controller.profileImagePath.value.isNotEmpty)
                  _buildSourceOption(
                    icon: Icons.delete_rounded,
                    label: 'Hapus',
                    color: AppTheme.accentRed,
                    onTap: () {
                      Get.back();
                      controller.profileImagePath.value = '';
                    },
                  ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSourceOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.accentCyan.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppTheme.accentCyan, size: 20),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(
                  color: AppTheme.textMuted,
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(
                  color: AppTheme.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(color: AppTheme.dividerColor, height: 1);
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  color: AppTheme.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Divider(color: AppTheme.dividerColor, height: 1),
    );
  }
}
