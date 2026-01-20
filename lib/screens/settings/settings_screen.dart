import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../auth/sign_in_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  bool _soundEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Settings',
            style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _sectionTitle('Preferences'),
          _switchTile(
              'Push Notifications',
              'Receive workout reminders',
              Icons.notifications_outlined,
              _notificationsEnabled,
              (v) => setState(() => _notificationsEnabled = v)),
          _switchTile('Dark Mode', 'Use dark theme', Icons.dark_mode_outlined,
              _darkMode, (v) => setState(() => _darkMode = v)),
          _switchTile(
              'Sound Effects',
              'Play sounds during workouts',
              Icons.volume_up_outlined,
              _soundEnabled,
              (v) => setState(() => _soundEnabled = v)),
          const SizedBox(height: 24),
          _sectionTitle('Account'),
          _menuTile('Change Password', 'Update your password',
              Icons.lock_outline, () {}),
          _menuTile('Privacy Settings', 'Manage your data',
              Icons.security_outlined, () {}),
          _menuTile('Connected Apps', 'Manage integrations',
              Icons.link_outlined, () {}),
          const SizedBox(height: 24),
          _sectionTitle('Support'),
          _menuTile(
              'Help Center', 'Get help and FAQs', Icons.help_outline, () {}),
          _menuTile('Contact Us', 'Reach our support team',
              Icons.email_outlined, () {}),
          _menuTile(
              'Rate App', 'Share your feedback', Icons.star_outline, () {}),
          const SizedBox(height: 24),
          _sectionTitle('Danger Zone'),
          Container(
            decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              onTap: () => _showDeleteDialog(context),
              leading: Icon(Icons.delete_outline, color: AppColors.error),
              title: Text('Delete Account',
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500, color: AppColors.error)),
              subtitle: Text('Permanently remove your account',
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: AppColors.error.withOpacity(0.7))),
            ),
          ),
          const SizedBox(height: 32),
          Center(
              child: Text('Version 1.0.0',
                  style: GoogleFonts.poppins(
                      color: AppColors.textGrey, fontSize: 13))),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(title,
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark)),
      );

  Widget _switchTile(String title, String subtitle, IconData icon, bool value,
          Function(bool) onChanged) =>
      Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12)),
        child: SwitchListTile(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.primary,
          secondary: Icon(icon, color: AppColors.primary),
          title: Text(title,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          subtitle: Text(subtitle,
              style:
                  GoogleFonts.poppins(fontSize: 12, color: AppColors.textGrey)),
        ),
      );

  Widget _menuTile(
          String title, String subtitle, IconData icon, VoidCallback onTap) =>
      Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          onTap: onTap,
          leading: Icon(icon, color: AppColors.primary),
          title: Text(title,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          subtitle: Text(subtitle,
              style:
                  GoogleFonts.poppins(fontSize: 12, color: AppColors.textGrey)),
          trailing: Icon(Icons.arrow_forward_ios,
              size: 16, color: AppColors.textGrey),
        ),
      );

  void _showDeleteDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
              title: Text('Delete Account?',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              content: Text(
                  'This action cannot be undone. All your data will be permanently deleted.',
                  style: GoogleFonts.poppins()),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text('Cancel', style: GoogleFonts.poppins())),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const SignInScreen()),
                      (_) => false),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error),
                  child: Text('Delete',
                      style: GoogleFonts.poppins(color: Colors.white)),
                ),
              ],
            ));
  }
}
