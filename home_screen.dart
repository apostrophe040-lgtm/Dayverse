import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/premium_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final date = _dateLabel(now);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(
          children: [
            Container(
              height: 42, width: 42,
              decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.blur_on_rounded, color: AppColors.accent, size: 25),
            ),
            const SizedBox(width: 11),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('DAYVERSE', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, letterSpacing: 2.2)),
              Text('MAKE LIFE MEANINGFUL', style: TextStyle(fontSize: 8, letterSpacing: 1.35, color: AppColors.muted)),
            ]),
            const Spacer(),
            IconButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('You’re all caught up.'))),
              icon: const Icon(Icons.notifications_none_rounded, color: AppColors.muted),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Text(date.toUpperCase(), style: const TextStyle(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
        const SizedBox(height: 9),
        Text(_greeting(), style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: 5),
        const Text('Make today count. One meaningful step at a time.', style: TextStyle(color: AppColors.muted, fontSize: 13)),
        const SizedBox(height: 24),
        PremiumCard(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Expanded(child: Text('YOUR DAY, IN FOCUS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.3, color: AppColors.muted))),
              Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), decoration: BoxDecoration(color: AppColors.accentSoft, borderRadius: BorderRadius.circular(20)), child: const Text('TODAY', style: TextStyle(color: AppColors.accent, fontSize: 9, fontWeight: FontWeight.w800))),
            ]),
            const SizedBox(height: 20),
            Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              SizedBox(
                height: 82, width: 82,
                child: Stack(fit: StackFit.expand, children: [
                  CircularProgressIndicator(value: .35, strokeWidth: 7, backgroundColor: AppColors.surface2, valueColor: const AlwaysStoppedAnimation(AppColors.accent), strokeCap: StrokeCap.round),
                  const Center(child: Text('35%', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800))),
                ]),
              ),
              const SizedBox(width: 18),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('A good start.', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
                SizedBox(height: 5),
                Text('You’ve made space for what matters. Keep your momentum gentle and steady.', style: TextStyle(color: AppColors.muted, fontSize: 12, height: 1.45)),
              ])),
            ]),
            const SizedBox(height: 18),
            const Divider(color: AppColors.border, height: 1),
            const SizedBox(height: 14),
            const Row(children: [
              _MiniStat(icon: Icons.check_circle_outline_rounded, value: '2', label: 'Completed'),
              SizedBox(width: 22),
              _MiniStat(icon: Icons.radio_button_unchecked_rounded, value: '4', label: 'In focus'),
              SizedBox(width: 22),
              _MiniStat(icon: Icons.flag_outlined, value: '1', label: 'Priority'),
            ]),
          ]),
        ),
        const SizedBox(height: 25),
        const SectionHeading('Today’s priorities', action: 'VIEW ALL'),
        const SizedBox(height: 12),
        const _PriorityTile(title: 'Make room for deep work', subtitle: 'Focus block · 45 min', done: true),
        const SizedBox(height: 9),
        const _PriorityTile(title: 'Plan the week ahead', subtitle: 'Personal · 15 min'),
        const SizedBox(height: 9),
        const _PriorityTile(title: 'Take a mindful break', subtitle: 'Wellbeing · 10 min'),
        const SizedBox(height: 25),
        const SectionHeading('Your spaces'),
        const SizedBox(height: 12),
        Row(children: const [
          Expanded(child: _SpaceCard(icon: Icons.calendar_month_rounded, title: 'Dayflow', subtitle: 'Plan your day', color: AppColors.accent)),
          SizedBox(width: 10),
          Expanded(child: _SpaceCard(icon: Icons.auto_awesome_rounded, title: 'Mindspace', subtitle: 'Clear your mind', color: AppColors.success)),
        ]),
        const SizedBox(height: 10),
        Row(children: const [
          Expanded(child: _SpaceCard(icon: Icons.flag_rounded, title: 'Goals', subtitle: 'Move forward', color: Color(0xFFE5B77A))),
          SizedBox(width: 10),
          Expanded(child: _SpaceCard(icon: Icons.spa_rounded, title: 'Habits', subtitle: 'Grow gently', color: Color(0xFFC4A5F2))),
        ]),
        const SizedBox(height: 24),
        PremiumCard(
          child: Row(children: [
            Container(height: 38, width: 38, decoration: BoxDecoration(color: AppColors.accentSoft, borderRadius: BorderRadius.circular(13)), child: const Icon(Icons.lightbulb_outline_rounded, color: AppColors.accent)),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('A thought for today', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              SizedBox(height: 4),
              Text('Small, consistent actions create a life you’re proud of.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
            ])),
          ]),
        ),
      ],
    );
  }

  static String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning.';
    if (hour < 17) return 'Good afternoon.';
    return 'Good evening.';
  }

  static String _dateLabel(DateTime date) {
    const weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    return '${weekdays[date.weekday - 1]}, ${months[date.month - 1]} ${date.day}';
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.icon, required this.value, required this.label});
  final IconData icon; final String value; final String label;
  @override
  Widget build(BuildContext context) => Expanded(child: Row(children: [
    Icon(icon, size: 15, color: AppColors.muted), const SizedBox(width: 6),
    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
      Text(label, style: const TextStyle(fontSize: 9, color: AppColors.muted)),
    ]),
  ]));
}

class _PriorityTile extends StatelessWidget {
  const _PriorityTile({required this.title, required this.subtitle, this.done = false});
  final String title, subtitle; final bool done;
  @override
  Widget build(BuildContext context) => PremiumCard(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
    child: Row(children: [
      Icon(done ? Icons.check_circle_rounded : Icons.circle_outlined, color: done ? AppColors.success : AppColors.muted, size: 21),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w650, decoration: done ? TextDecoration.lineThrough : null, color: done ? AppColors.muted : AppColors.text)),
        const SizedBox(height: 3), Text(subtitle, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
      ])),
      const Icon(Icons.more_horiz_rounded, color: AppColors.muted, size: 19),
    ]),
  );
}

class _SpaceCard extends StatelessWidget {
  const _SpaceCard({required this.icon, required this.title, required this.subtitle, required this.color});
  final IconData icon; final String title, subtitle; final Color color;
  @override
  Widget build(BuildContext context) => PremiumCard(
    padding: const EdgeInsets.all(15),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: color, size: 21), const SizedBox(height: 15),
      Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
      const SizedBox(height: 3), Text(subtitle, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
    ]),
  );
}
