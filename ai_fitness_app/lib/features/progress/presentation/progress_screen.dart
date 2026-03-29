import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(strings.t('progress'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ProgressCard(
            title: 'Adherence score',
            value: '87%',
            subtitle: 'Last 4 weeks',
          ),
          _ProgressCard(
            title: 'Form quality',
            value: 'B+',
            subtitle: 'Improved from C+ this month',
          ),
          _ProgressCard(
            title: 'Streak badge',
            value: '12 days',
            subtitle: 'Next milestone: 21 days',
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Text(
          value,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}
