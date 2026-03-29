import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';

class NutritionScreen extends StatelessWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(strings.t('nutrition'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(strings.t('calories'), style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const LinearProgressIndicator(value: 0.69),
                  const SizedBox(height: 8),
                  const Text('1,240 / 1,800 kcal'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(strings.t('scanMeal')),
              subtitle: Text(strings.t('comingSoon')),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              leading: Icon(Icons.breakfast_dining_outlined),
              title: Text('Pho bo'),
              subtitle: Text('500 kcal'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.lunch_dining_outlined),
              title: Text('Com ga'),
              subtitle: Text('600 kcal'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.emoji_food_beverage_outlined),
              title: Text('Tao'),
              subtitle: Text('140 kcal'),
            ),
          ),
        ],
      ),
    );
  }
}
