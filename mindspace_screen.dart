import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/premium_card.dart';

class MindspaceScreen extends StatefulWidget {
  const MindspaceScreen({super.key});
  @override
  State<MindspaceScreen> createState() => _MindspaceScreenState();
}

class _MindspaceScreenState extends State<MindspaceScreen> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  final List<Map<String, String>> _notes = [
    {'title': 'A fresh perspective', 'body': 'Progress is built through small, repeatable choices.'},
    {'title': 'Ideas to explore', 'body': 'Create more space for curiosity and learning.'},
  ];

  void _save() {
    if (_title.text.trim().isEmpty && _body.text.trim().isEmpty) return;
    setState(() {
      _notes.insert(0, {'title': _title.text.trim().isEmpty ? 'Untitled note' : _title.text.trim(), 'body': _body.text.trim()});
      _title.clear(); _body.clear();
    });
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() { _title.dispose(); _body.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    Text('YOUR INNER SPACE', style: const TextStyle(color: AppColors.muted, fontSize: 10, letterSpacing: 1.4, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    Text('Mindspace', style: Theme.of(context).textTheme.headlineLarge),
    const SizedBox(height: 5),
    const Text('Capture thoughts before they drift away.', style: TextStyle(color: AppColors.muted, fontSize: 13)),
    const SizedBox(height: 22),
    PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('QUICK CAPTURE', style: TextStyle(fontSize: 10, letterSpacing: 1.2, color: AppColors.muted, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      TextField(controller: _title, decoration: const InputDecoration(hintText: 'Give this thought a title')),
      const SizedBox(height: 9),
      TextField(controller: _body, minLines: 3, maxLines: 5, decoration: const InputDecoration(hintText: 'Write freely…')),
      const SizedBox(height: 12),
      Align(alignment: Alignment.centerRight, child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.bookmark_add_outlined, size: 17), label: const Text('Save note'))),
    ])),
    const SizedBox(height: 24),
    const SectionHeading('Recent thoughts'),
    const SizedBox(height: 12),
    ..._notes.map((note) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [const Icon(Icons.sticky_note_2_outlined, color: AppColors.accent, size: 18), const SizedBox(width: 8), Expanded(child: Text(note['title']!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700))),]),
        const SizedBox(height: 8), Text(note['body']!, style: const TextStyle(color: AppColors.muted, fontSize: 12, height: 1.5)),
      ])),
    )),
  ]);
}
