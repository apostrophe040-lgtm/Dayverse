import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/premium_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    Text('YOUR DAYVERSE', style: const TextStyle(color: AppColors.muted, fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    Text('Your space.', style: Theme.of(context).textTheme.headlineLarge),
    const SizedBox(height: 22),
    PremiumCard(child: Row(children: [
      Container(height: 54, width: 54, decoration: BoxDecoration(color: AppColors.accentSoft, borderRadius: BorderRadius.circular(18)), child: const Icon(Icons.person_rounded, color: AppColors.accent, size: 28)),
      const SizedBox(width: 14),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Welcome to DAYVERSE', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
        SizedBox(height: 4), Text('Make life meaningful.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
      ])),
      const Icon(Icons.edit_outlined, color: AppColors.muted, size: 19),
    ])),
    const SizedBox(height: 20),
    const _SettingTile(icon: Icons.palette_outlined, title: 'Appearance', subtitle: 'Dark mode · Premium graphite'),
    const _SettingTile(icon: Icons.language_rounded, title: 'Language', subtitle: 'English'),
    const _SettingTile(icon: Icons.notifications_none_rounded, title: 'Notifications', subtitle: 'Manage reminders'),
    const _SettingTile(icon: Icons.lock_outline_rounded, title: 'Privacy & security', subtitle: 'Your data belongs to you'),
    const _SettingTile(icon: Icons.info_outline_rounded, title: 'About DAYVERSE', subtitle: 'Version 1.0.0'),
  ]);
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({required this.icon, required this.title, required this.subtitle});
  final IconData icon; final String title, subtitle;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: PremiumCard(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14), child: Row(children: [
      Icon(icon, color: AppColors.accent, size: 20), const SizedBox(width: 13),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w650)),
        const SizedBox(height: 3), Text(subtitle, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
      ])),
      const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
    ])),
  );
}
