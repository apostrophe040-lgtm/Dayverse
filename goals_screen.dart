import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/premium_card.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});
  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  final List<_Goal> _goals = [
    _Goal('Build a reading habit', 'Read 12 books this year', .42, Icons.menu_book_rounded),
    _Goal('Protect my focus', 'Complete 20 deep-work sessions', .65, Icons.center_focus_strong_rounded),
    _Goal('Move consistently', 'Exercise 4 times each week', .25, Icons.directions_run_rounded),
  ];

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    Text('THE BIGGER PICTURE', style: const TextStyle(color: AppColors.muted, fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    Text('Your goals', style: Theme.of(context).textTheme.headlineLarge),
    const SizedBox(height: 5),
    const Text('Meaningful progress, at your own pace.', style: TextStyle(color: AppColors.muted, fontSize: 13)),
    const SizedBox(height: 22),
    ..._goals.map((goal) => Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.accentSoft, borderRadius: BorderRadius.circular(13)), child: Icon(goal.icon, color: AppColors.accent, size: 20)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(goal.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 3), Text(goal.subtitle, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
          ])),
          Text('${(goal.progress * 100).round()}%', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.accent)),
        ]),
        const SizedBox(height: 16),
        ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: goal.progress, minHeight: 6, backgroundColor: AppColors.surface2, color: AppColors.accent)),
        const SizedBox(height: 12),
        Row(children: [
          const Text('Keep moving forward', style: TextStyle(fontSize: 10, color: AppColors.muted)),
          const Spacer(),
          TextButton(onPressed: () => setState(() => goal.progress = (goal.progress + .05).clamp(0, 1)), child: const Text('+ Add progress')),
        ]),
      ])),
    )),
  ]);
}

class _Goal {
  _Goal(this.title, this.subtitle, this.progress, this.icon);
  final String title, subtitle;
  double progress;
  final IconData icon;
}
