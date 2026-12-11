import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/premium_card.dart';

class DayflowScreen extends StatefulWidget {
  const DayflowScreen({super.key});
  @override
  State<DayflowScreen> createState() => _DayflowScreenState();
}

class _DayflowScreenState extends State<DayflowScreen> {
  final _controller = TextEditingController();
  final List<String> _tasks = ['Review priorities', 'Move your body', 'Read for 20 minutes'];
  final Set<int> _done = {0};

  void _addTask() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    setState(() { _tasks.add(value); _controller.clear(); });
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const _Header(eyebrow: 'YOUR DAILY RHYTHM', title: 'Dayflow', subtitle: 'A little structure creates room to live.'),
    const SizedBox(height: 22),
    PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('CAPTURE A TASK', style: TextStyle(fontSize: 10, letterSpacing: 1.2, color: AppColors.muted, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: TextField(controller: _controller, onSubmitted: (_) => _addTask(), decoration: const InputDecoration(hintText: 'What matters today?', isDense: true))),
        const SizedBox(width: 8),
        IconButton.filled(onPressed: _addTask, icon: const Icon(Icons.add_rounded)),
      ]),
    ])),
    const SizedBox(height: 24),
    SectionHeading('Your tasks', action: '${_done.length}/${_tasks.length} DONE'),
    const SizedBox(height: 12),
    ...List.generate(_tasks.length, (i) => Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: PremiumCard(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13), child: Row(children: [
        Checkbox(value: _done.contains(i), onChanged: (v) => setState(() => v == true ? _done.add(i) : _done.remove(i))),
        const SizedBox(width: 7),
        Expanded(child: Text(_tasks[i], style: TextStyle(fontSize: 13, decoration: _done.contains(i) ? TextDecoration.lineThrough : null, color: _done.contains(i) ? AppColors.muted : AppColors.text))),
        IconButton(onPressed: () => setState(() { _tasks.removeAt(i); _done.removeWhere((x) => x >= _tasks.length); }), icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.muted)),
      ])),
    )),
    const SizedBox(height: 14),
    const PremiumCard(child: Row(children: [Icon(Icons.tips_and_updates_outlined, color: AppColors.accent), SizedBox(width: 12), Expanded(child: Text('Choose three meaningful priorities. The rest can wait.', style: TextStyle(fontSize: 12, color: AppColors.muted)))])),
  ]);
}

class _Header extends StatelessWidget {
  const _Header({required this.eyebrow, required this.title, required this.subtitle});
  final String eyebrow, title, subtitle;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(eyebrow, style: const TextStyle(color: AppColors.muted, fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8), Text(title, style: Theme.of(context).textTheme.headlineLarge),
    const SizedBox(height: 5), Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 13)),
  ]);
}
